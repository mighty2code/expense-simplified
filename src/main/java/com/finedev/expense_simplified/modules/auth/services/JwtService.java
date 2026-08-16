package com.finedev.expense_simplified.modules.auth.services;

import com.finedev.expense_simplified.modules.auth.data.models.UserEntity;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.util.Date;
import java.util.UUID;

@Service
public class JwtService {

        private final SecretKey secretKey;
        private final long tokenExpiration;

        public JwtService(@Value("${app.jwt.secret}") String secret,
                        @Value("${app.jwt.token-expiration-millis}") long tokenExpiration) {
                this.secretKey = Keys.hmacShaKeyFor(Decoders.BASE64.decode(secret));
                this.tokenExpiration = tokenExpiration;
        }

        public String generateToken(UserEntity user) {
            return Jwts.builder()
                .subject(user.getId().toString())
                .claim("email", user.getEmail())
                .issuedAt(new Date())
                .expiration(new Date(System.currentTimeMillis() + tokenExpiration))
                .signWith(secretKey, Jwts.SIG.HS256)
                .compact();
        }

        public io.jsonwebtoken.Claims getClaims(String token) {
            return Jwts.parser()
                    .verifyWith(secretKey)
                    .build()
                    .parseSignedClaims(token)
                    .getPayload();
        }

        public UUID extractUserId(String token) {
            return UUID.fromString(getClaims(token).getSubject());
        }

        public String extractEmail(String token) {
            return getClaims(token).get("email", String.class);
        }

        public boolean isTokenValid(String token) {
            try {
                Date expiration = getClaims(token).getExpiration();
                return expiration.after(new Date());
            } catch (Exception e) {
                return false;
            }
        }
}
