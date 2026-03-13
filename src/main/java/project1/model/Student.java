package project1.model;

public class Student {

    private int id;
    private String name;
    private int age;
    private String password;

    // Default Constructor
    public Student() {}

    // Parameterized Constructor
    public Student(int id, String name, int age, String password) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.password = password;
    }

    // Getters & Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    // Helpful for debugging
    @Override
    public String toString() {
        return "Student [id=" + id +
               ", name=" + name +
               ", age=" + age +
               ", password=" + password + "]";
    }
}
