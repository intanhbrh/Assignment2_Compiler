package compiler;

import java.util.ArrayList;

public class CodeGenerator {
    private int tempCounter = 0;
    private ArrayList<String> code = new ArrayList<>();
    
    public String newTemp() {
        return "t" + (tempCounter++);
    }
    
    public void emit(String instruction) {
        code.add(instruction);
    }
    
    public void printCode() {
        System.out.println("\n========== THREE-ADDRESS CODE ==========");
        for (String line : code) {
            System.out.println(line);
        }
        System.out.println("========================================\n");
    }
    
    public ArrayList<String> getCode() {
        return code;
    }
}
