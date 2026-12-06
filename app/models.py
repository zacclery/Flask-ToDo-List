
from app import db

class Task(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    content = db.Column(db.Text)
    done = db.Column(db.Boolean, default=False)
    priority = db.Column(db.String(10), default='Medium')

    def __init__(self, content, priority='Medium'):
        self.content = content
        self.priority = priority

    def __repr__(self):
        return f'<Task {self.id}: {self.done}, Priority: {self.priority}>'
