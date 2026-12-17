class Event {
    private Date startDate;
    
    public Event(Date d) { 
        this.startDate = d; 
    }
}

Date date = new Date(2026, 12, 12);
Event meeting = new Event(date);

// Mutating local variable outside Event...
date.setYear(2030); 

// BUG: meeting's private state is now 2030!