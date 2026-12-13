package org.example;
import java.util.Scanner;

public class BuggyInputCalculator {
  public static void main(String[] args) {
    Scanner sc = new Scanner(System.in);

    System.out.print("1つ目の整数を入力してください: ");
    int x = sc.nextInt();

    System.out.print("2つ目の整数を入力してください: ");
    int y = sc.nextInt();

    int result = subtract(x, y);
    System.out.println("差分の結果: " + result);
  }

  private static int subtract(int a, int b) {
    // 演算子の間違い + → -
    return a - b;
  }
}