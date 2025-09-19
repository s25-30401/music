package model;

public class AlbumDTO {
	private int id;
	private String title;
	private String artist;
	private String releaseDate;
	private String genre;

	public AlbumDTO() {}

	public AlbumDTO(String title, String artist, String releaseDate, String genre) {
		this.title = title;
		this.artist = artist;
		this.releaseDate = releaseDate;
		this.genre = genre;
	}

	// Getter / Setter
	public int getId() { return id; }
	public void setId(int id) { this.id = id; }

	public String getTitle() { return title; }
	public void setTitle(String title) { this.title = title; }

	public String getArtist() { return artist; }
	public void setArtist(String artist) { this.artist = artist; }

	public String getReleaseDate() { return releaseDate; }
	public void setReleaseDate(String releaseDate) { this.releaseDate = releaseDate; }

	public String getGenre() { return genre; }
	public void setGenre(String genre) { this.genre = genre; }
}
