package com.pension.entity;
import jakarta.validation.constraints.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import java.math.BigDecimal;
import java.time.LocalDate;




@Entity
@Table(name = "DEDUCATION_DETAILS", schema = "DEMO")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Deduction {

    @Id
    @NotBlank(message = "employeeId")
    @Column(name = "EMPLOYEE_ID")
    private String employeeId;


    @Column(name = "PENSION_WITHHOLD")
    private String withholdPension;

    @Pattern(regexp = "^[0-9]{1,3}(\\.[0-9]{1,2})?$", message = "Enter valid percentage")
    @Column(name = "WITHHOLD_AMOUNT_PERCENT")
    private String amountPercent;

    @Column(name = "PROVISIONAL_PENSION")
    private String provisionalPension;

    @DecimalMin(value = "0.0", inclusive = true, message = "Invalid provisional pension amount")
    @Column(name = "PROVISIONAL_PENSION_AMOUNT")
    private BigDecimal provisionalPensionAmount;

    @Column(name = "PROVISIONAL_GRATUITY")
    private String provisionalGratuity;

    @DecimalMin(value = "0.0", inclusive = true, message = "Invalid provisional gratuity amount")
    @Column(name = "PROVISIONAL_GRATUITY_AMOUNT")
    private BigDecimal provisionalGratuityAmount;

    @Column(name = "STOPPED_GRATUITY")
    private String stoppedGratuity;

    @DecimalMin(value = "0.0", inclusive = true, message = "Invalid stopped gratuity amount")
    @Column(name = "STOPPED_GRATUITY_AMOUNT")
    private BigDecimal stoppedGratuityAmount;
    }