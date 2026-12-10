import { TaskStatus } from "./TaskStatus";

export interface Task{
  id: string;
  title: string;
  isImportant: boolean;
  note?: string;
  status: TaskStatus;
}