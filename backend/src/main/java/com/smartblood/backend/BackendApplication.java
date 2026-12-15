package com.smartblood.backend;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

@SpringBootApplication
public class BackendApplication {

	public static void main(String[] args) {

		String password = "Admin@123";

		BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

		System.out.println("========================================");
		System.out.println("Password Length = " + password.length());
		System.out.println("Password = [" + password + "]");

		String hash = encoder.encode(password);

		System.out.println("Generated Hash = " + hash);
		System.out.println("Self Match = " + encoder.matches(password, hash));
		System.out.println("========================================");

		SpringApplication.run(BackendApplication.class, args);
	}
}