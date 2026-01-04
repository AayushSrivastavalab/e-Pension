package com.pension.entity;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "FAMILY_DETAILS", schema = "DEMO")
@Data
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true) // <-- Add this to avoid unknown fields error
public class Family {

    @EmbeddedId
    private FamilyId id;


    @Column(name = "G_DOB")
    private String guardianDOB;

    @Column(name = "G_RELATION")
    private String guardianRelation;

    @Column(name = "G_LOCALITY")
    private String guardianLocality;

    @Column(name = "G_PIN")
    private String guardianPIN;

    @Column(name = "G_STATE")
    private String guardianState;
}
