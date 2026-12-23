cat > Animal.java <<'X'
class Animal {
    String sound() { return "..."; }
}
X
cat > Dog.java <<'X'
class Dog extends Animal {
    @Override
    String sound() { return "Woof"; }
}
X
cat > Main.java <<'X'
class Main {
    public static void main(String[] args) {
        Animal pet = new Dog();
        System.out.println(pet.sound());
    }
}
X
