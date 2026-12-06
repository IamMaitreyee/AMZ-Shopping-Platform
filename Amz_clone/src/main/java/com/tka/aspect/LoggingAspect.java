package com.tka.aspect;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.After;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;



@Aspect
@Component
public class LoggingAspect {

	@Before("execution(* com.tka.service.*.*(..))")
    public void beforeMethod(JoinPoint joinPoint) {

        System.err.println("Before Method: "
                + joinPoint.getSignature().getName());
    }

	
	
    @After("execution(* com.tka.service.*.*(..))")
    public void afterMethod(JoinPoint joinPoint) {

        System.err.println("After Method: "
                + joinPoint.getSignature().getName());
    }
	
}
