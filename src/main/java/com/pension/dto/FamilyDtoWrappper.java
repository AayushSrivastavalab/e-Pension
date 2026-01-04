package com.pension.dto;


import lombok.Data;

import java.util.List;

@Data
public class FamilyDtoWrappper {
    private String employeeId;
    private List<FamilyDTO> familyMembers;
}
