package compiler;

import java.io.*;
import java_cup.runtime.*;

public class Main {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.out.println("Usage: java compiler.Main <input_file>");
            return;
        }
        
        String inputFile = args[0];
        
        try {
            
System.out.println("==========================================");
            System.out.println("COMPILER OUTPUT");
            
System.out.println("==========================================");
            System.out.println("Input file: " + inputFile);
            
System.out.println("==========================================");
            
            FileReader fileReader = new FileReader(inputFile);
            Lexer lexer = new Lexer(fileReader);
            parser parser = new parser(lexer);
            
            System.out.println("PARSING...");
            Symbol result = parser.parse();
            
            
System.out.println("==========================================");
            System.out.println("PARSING COMPLETED SUCCESSFULLY!");
            
System.out.println("==========================================");
            
        } catch (FileNotFoundException e) {
            System.err.println("Error: File not found - " + inputFile);
        } catch (Exception e) {
            
System.err.println("==========================================");
            System.err.println("PARSING FAILED!");
            
System.err.println("==========================================");
            e.printStackTrace();
        }
    }
}
