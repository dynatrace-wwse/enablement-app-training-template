# 5. Run a Workshop

A workshop is a training taught to a group at a set time. You need to be a **registered trainer** to book one. Ask WW-SE-COE-Enablement@dynatrace.com.

## Book

Open **Workshops** and press **+ New workshop**.

![The top of the booking form: title, description, training, branch and roster](img/workshop-create.png)

| Field | Good to know |
|---|---|
| **Training** | One workshop teaches one training |
| **Date, time, time zone** | Learners see their own local time |
| **Max seats** | Set a number. With 0 (unlimited), machines are planned only for the people on the roster |
| **Roster** | Optional, one email per line. These people see the workshop on their home page |
| **Co-trainers** | Up to 5 trainers in all, with the same rights in the class |
| **Learner environments** | The tenant choice from step 1 |

## Plan for the size of the class

- **Machines.** Orbital plans them from **Max seats** plus the trainers, not from who comes. One machine holds 5 labs of most trainings, and 15 of a light one such as Kubernetes 101. **Infrastructure** shows the plan.
- **Start time.** Machines start 45 minutes before the class. For more than 20 people, or a lab that takes long to build, set 2 to 3 hours. A shared machine starts 24 hours before.
- **Created tenants.** There is a daily limit, shared by all trainers. Book early: the form shows if your class fits, or the next dates that do.
- **One tenant for the class.** Put every email in the roster. Only a few more people can join later.

## Invite

| Way | For |
|---|---|
| **Roster** | People you know in advance |
| **Join code**, 6 characters | Anyone who has it, while seats are free. Treat it like a key |
| **Workshop page** | Workshops with created tenants. The link is on the **Team** tab |

If tenants are created, each person must accept the Dynatrace invitation before the class. Check the **Environments** tab the day before.

## Teach

1. **Infrastructure**, then **Start provisioning**, when the machines are up. The labs are then ready when people arrive.
2. **Open Classroom.** Learners can read your welcome text and chat. They have no steps yet.
3. **Start workshop.** The steps open. Missing labs are built now.
4. **Set the pace.** **Hold the class here** is on at the start: learners cannot open a step after yours. Move the class forward, or switch it off so that everyone works at their own pace.
5. **End workshop** when everybody has finished.

![The trainer's view with an open classroom: Start workshop, Infrastructure, and the welcome text](img/workshop-classroom.png)

![Infrastructure: how long before the start the machines run, the duration, and Start provisioning](img/workshop-infrastructure.png)

!!! danger "End is final"
    It deletes every lab of the workshop. An ended workshop cannot be started again. For a break, do nothing.

## Practise first

Book a workshop with two or three colleagues and switch on **Use self-service lanes**. It uses a machine that is always on, if that machine has room. Otherwise a new one is started. This works for up to 5 people, trainers included.

<!-- LAB_QUESTION
type: multiple-choice
question: "The class takes a one-hour lunch break. What do you do with the workshop?"
options:
  - "End it and start it again after lunch"
  - "Nothing"
  - "Close the Classroom and delete the labs"
correct: 1
explanation: "End deletes the labs and cannot be undone. During a break you leave the workshop running."
-->

<!-- LAB_NO_SOLUTION: reading step, nothing in the environment changes -->
