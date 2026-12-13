package org.example;

import java.util.Scanner;
import java.util.List;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;

public class Main {
  public static void main(String[] args) {
    Scanner sc = new Scanner(System.in);
    Map<String, List<String>> classMap = new LinkedHashMap<>();

    while (true) {
      System.out.print("クラス名を入力してください(終了でストップ): ");
      String className = sc.nextLine();
      if (className.equals("終了")) {
        break;
      }

      System.out.print("生徒名を入力してください: ");
      String studentName = sc.nextLine();

      if (!classMap.containsKey(className)) {
        classMap.put(className, new ArrayList<>());
      }

      List<String> students = classMap.get(className);
      students.add(studentName);
    }

    //表示
    System.out.println("---クラスと生徒一覧---");
    for (String className : classMap.keySet()) {
      System.out.println(className + ": " + classMap.get(className));
    }
  }
}