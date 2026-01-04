package com.pension.entity;

import jakarta.persistence.Entity;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;


@Data
@AllArgsConstructor
@NoArgsConstructor
public class User {
    private String fullname;
    private String dob;
    private String phone;
    private String email;
    private String address;
    private String psw  ;
    private String pswRepeat;

}


