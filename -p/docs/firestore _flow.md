This is a map of how the collections in Firestore work
groups
    groupId
        name
        description
        createdAt
tasks
    taskId
        title
        description
        groupId: groupId
        userId: userId
        ...


groups
  └── groupId
        ├── name: "Team Alpha"
        ├── createdBy: "uid123"
        └── members
             ├── uid123  { role: "admin", joinedAt: ... }
             └── uid456  { role: "member", joinedAt: ... }
