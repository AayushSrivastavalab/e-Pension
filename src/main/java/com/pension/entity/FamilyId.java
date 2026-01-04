package com.pension.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Embeddable
@Data
@NoArgsConstructor
@AllArgsConstructor
public class FamilyId implements Serializable {

    @Column(name = "EMPLOYEE_ID")
    private String employeeId;
    @Column(name = "G_NAME")
    private String guardianName;
}
