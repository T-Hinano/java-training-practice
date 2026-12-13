package org.example;

import java.util.ArrayList;
import java.util.List;

public class Main {
  public static void main(String[] args) {
    List<Student> studentList = new ArrayList<>();

    studentList.add(new Student("Alice",85));
    studentList.add(new Student("Elen",35));
    studentList.add(new Student("Bob",80));
    studentList.add(new Student("Mark",70));
    studentList.add(new Student("Ela",55));

    List<String> result = studentList.stream()
        .filter(student -> student.getScore() >= 80)
        .map(Student::getName)
        .map(String::toUpperCase)
        .toList();

    System.out.println(result);
  }
}
