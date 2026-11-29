import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { PostListPageComponent } from './pages/post-list-page/post-list-page.component';
import { PostDetailPageComponent } from './pages/post-detail-page/post-detail-page.component';

const routes: Routes = [
  { path: '', component: PostListPageComponent },
  { path: 'posts/:id', component: PostDetailPageComponent }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class PostsRoutingModule {}
