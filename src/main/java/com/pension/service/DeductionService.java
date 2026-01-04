package com.pension.service;


import com.pension.entity.Deduction;
import com.pension.repository.DeductionRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


@Service
public class DeductionService {



    @Autowired
    private DeductionRepo deductionRepo;


    public int saveDeduction(Deduction deduction){
        System.out.println("info"+ deduction.toString());
        deductionRepo.saveAndFlush(deduction);
        return 1;
    }
}
