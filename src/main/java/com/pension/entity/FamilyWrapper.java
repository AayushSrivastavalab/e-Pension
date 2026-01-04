package com.pension.entity;

import lombok.Data;
import java.util.List;

@Data
public class FamilyWrapper {
    private String employeeId;
    private List<Family> familyMembers;
}
