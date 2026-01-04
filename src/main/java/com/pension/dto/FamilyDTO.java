package com.pension.dto;


import lombok.Data;

@Data
public class FamilyDTO {


    private String employeeId;
    private String guardianName;
    private String guardianDOB;
    private String guardianRelation;
    private String guardianLocality;
    private String guardianPIN;
    private String guardianState;
}
