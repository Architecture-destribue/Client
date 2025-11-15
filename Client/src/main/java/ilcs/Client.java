package ilcs;
public class Client {
	private int id;
	private String nom;
	private String prenom;
	private int age;
	
	 public Client() {
	 }
	 public int getId() {
		 return id;
	 }
	 public String getNom() {
			return nom;
		}
		public int getAge() {
			return age;
		}
		public String getPrenom() {
			return prenom;
		}
		public void setAge(int age) {
			this.age=age;
			
		}
		public void setId(int id) {
			this.id=id;
		}
		public void setNom(String nom) {
			this.nom=nom;
			
		}
	    public void setPrenom(String prenom) {
	    	this.prenom=prenom;
			
		}
}