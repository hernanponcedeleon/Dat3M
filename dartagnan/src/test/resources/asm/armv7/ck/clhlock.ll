; ModuleID = 'benchmarks/ck/clhlock.c'
source_filename = "benchmarks/ck/clhlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.ck_spinlock_clh = type { i32, ptr }

@x = dso_local global i32 0, align 4
@y = dso_local global i32 0, align 4
@nodes = dso_local global ptr null, align 4
@lock = dso_local global ptr null, align 4
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/clhlock.c\00", align 1
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %5 = load ptr, ptr %2, align 4
  %6 = ptrtoint ptr %5 to i32
  store i32 %6, ptr %3, align 4
  %7 = load ptr, ptr @nodes, align 4
  %8 = load i32, ptr %3, align 4
  %9 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i32 %8
  store ptr %9, ptr %4, align 4
  %10 = load ptr, ptr %4, align 4
  call void @ck_spinlock_clh_lock(ptr noundef @lock, ptr noundef %10)
  %11 = load i32, ptr @x, align 4
  %12 = add nsw i32 %11, 1
  store i32 %12, ptr @x, align 4
  %13 = load i32, ptr @y, align 4
  %14 = add nsw i32 %13, 1
  store i32 %14, ptr @y, align 4
  call void @ck_spinlock_clh_unlock(ptr noundef %4)
  ret ptr null
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_clh_lock(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %6 = load ptr, ptr %4, align 4
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 0
  store i32 1, ptr %7, align 4
  call void @ck_pr_fence_store_atomic()
  %8 = load ptr, ptr %3, align 4
  %9 = load ptr, ptr %4, align 4
  %10 = call ptr @ck_pr_fas_ptr(ptr noundef %8, ptr noundef %9)
  store ptr %10, ptr %5, align 4
  %11 = load ptr, ptr %5, align 4
  %12 = load ptr, ptr %4, align 4
  %13 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %12, i32 0, i32 1
  store ptr %11, ptr %13, align 4
  call void @ck_pr_fence_load()
  br label %14

14:                                               ; preds = %19, %2
  %15 = load ptr, ptr %5, align 4
  %16 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %15, i32 0, i32 0
  %17 = call i32 @ck_pr_md_load_uint(ptr noundef %16)
  %18 = icmp eq i32 %17, 1
  br i1 %18, label %19, label %20

19:                                               ; preds = %14
  call void @ck_pr_stall()
  br label %14, !llvm.loop !6

20:                                               ; preds = %14
  call void @ck_pr_fence_lock()
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_clh_unlock(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds ptr, ptr %4, i32 0
  %6 = load ptr, ptr %5, align 4
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 1
  %8 = load ptr, ptr %7, align 4
  store ptr %8, ptr %3, align 4
  call void @ck_pr_fence_unlock()
  %9 = load ptr, ptr %2, align 4
  %10 = load ptr, ptr %9, align 4
  %11 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %10, i32 0, i32 0
  call void @ck_pr_md_store_uint(ptr noundef %11, i32 noundef 0)
  %12 = load ptr, ptr %3, align 4
  %13 = load ptr, ptr %2, align 4
  store ptr %12, ptr %13, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.ck_spinlock_clh, align 4
  %5 = alloca ptr, align 4
  store i32 0, ptr %1, align 4
  call void @ck_spinlock_clh_init(ptr noundef @lock, ptr noundef %4)
  %6 = call noalias ptr @malloc(i32 noundef 24) #6
  store ptr %6, ptr @nodes, align 4
  store i32 0, ptr %3, align 4
  br label %7

7:                                                ; preds = %14, %0
  %8 = load i32, ptr %3, align 4
  %9 = icmp slt i32 %8, 3
  br i1 %9, label %10, label %17

10:                                               ; preds = %7
  %11 = load ptr, ptr @nodes, align 4
  %12 = load i32, ptr %3, align 4
  %13 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %11, i32 %12
  call void @ck_spinlock_clh_init(ptr noundef %5, ptr noundef %13)
  br label %14

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4
  %16 = add nsw i32 %15, 1
  store i32 %16, ptr %3, align 4
  br label %7, !llvm.loop !8

17:                                               ; preds = %7
  store i32 0, ptr %3, align 4
  br label %18

18:                                               ; preds = %30, %17
  %19 = load i32, ptr %3, align 4
  %20 = icmp slt i32 %19, 3
  br i1 %20, label %21, label %33

21:                                               ; preds = %18
  %22 = load i32, ptr %3, align 4
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22
  %24 = load i32, ptr %3, align 4
  %25 = inttoptr i32 %24 to ptr
  %26 = call i32 @pthread_create(ptr noundef %23, ptr noundef null, ptr noundef @run, ptr noundef %25) #7
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %28, label %29

28:                                               ; preds = %21
  call void @exit(i32 noundef 1) #8
  unreachable

29:                                               ; preds = %21
  br label %30

30:                                               ; preds = %29
  %31 = load i32, ptr %3, align 4
  %32 = add nsw i32 %31, 1
  store i32 %32, ptr %3, align 4
  br label %18, !llvm.loop !9

33:                                               ; preds = %18
  store i32 0, ptr %3, align 4
  br label %34

34:                                               ; preds = %45, %33
  %35 = load i32, ptr %3, align 4
  %36 = icmp slt i32 %35, 3
  br i1 %36, label %37, label %48

37:                                               ; preds = %34
  %38 = load i32, ptr %3, align 4
  %39 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %38
  %40 = load i32, ptr %39, align 4
  %41 = call i32 @pthread_join(i32 noundef %40, ptr noundef null)
  %42 = icmp ne i32 %41, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %37
  call void @exit(i32 noundef 1) #8
  unreachable

44:                                               ; preds = %37
  br label %45

45:                                               ; preds = %44
  %46 = load i32, ptr %3, align 4
  %47 = add nsw i32 %46, 1
  store i32 %47, ptr %3, align 4
  br label %34, !llvm.loop !10

48:                                               ; preds = %34
  %49 = load i32, ptr @x, align 4
  %50 = icmp eq i32 %49, 3
  br i1 %50, label %51, label %55

51:                                               ; preds = %48
  %52 = load i32, ptr @y, align 4
  %53 = icmp eq i32 %52, 3
  br i1 %53, label %54, label %55

54:                                               ; preds = %51
  br label %56

55:                                               ; preds = %51, %48
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.main) #9
  unreachable

56:                                               ; preds = %54
  %57 = load ptr, ptr @nodes, align 4
  call void @free(ptr noundef %57) #7
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_clh_init(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %5 = load ptr, ptr %4, align 4
  %6 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %5, i32 0, i32 1
  store ptr null, ptr %6, align 4
  %7 = load ptr, ptr %4, align 4
  %8 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i32 0, i32 0
  store i32 0, ptr %8, align 4
  %9 = load ptr, ptr %4, align 4
  %10 = load ptr, ptr %3, align 4
  store ptr %9, ptr %10, align 4
  call void @ck_pr_barrier()
  ret void
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #1

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_store_atomic() #0 {
  call void @ck_pr_fence_strict_store_atomic()
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  store ptr null, ptr %5, align 4
  store ptr null, ptr %6, align 4
  %7 = load ptr, ptr %5, align 4
  %8 = load ptr, ptr %6, align 4
  %9 = load ptr, ptr %3, align 4
  %10 = load ptr, ptr %4, align 4
  %11 = call { ptr, ptr } asm sideeffect "1:ldrex $0, [$2];strex $1, $3, [$2];cmp $1, #0;bne 1b;", "=&r,=&r,r,r,0,1,~{memory},~{cc}"(ptr %9, ptr %10, ptr %7, ptr %8) #7, !srcloc !11
  %12 = extractvalue { ptr, ptr } %11, 0
  %13 = extractvalue { ptr, ptr } %11, 1
  store ptr %12, ptr %5, align 4
  store ptr %13, ptr %6, align 4
  %14 = load ptr, ptr %5, align 4
  ret ptr %14
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_load() #0 {
  call void @ck_pr_fence_strict_load()
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = call i32 asm sideeffect "ldr $0, [$1];", "=r,r,~{memory}"(ptr %4) #7, !srcloc !12
  store i32 %5, ptr %3, align 4
  %6 = load i32, ptr %3, align 4
  ret i32 %6
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_stall() #0 {
  call void asm sideeffect "", "~{memory}"() #7, !srcloc !13
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_lock() #0 {
  call void @ck_pr_fence_strict_lock()
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_store_atomic() #0 {
  call void asm sideeffect "dmb st", "r,~{memory}"(i32 0) #7, !srcloc !14
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_load() #0 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !srcloc !15
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_lock() #0 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !srcloc !16
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_unlock() #0 {
  call void @ck_pr_fence_strict_unlock()
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  call void asm sideeffect "str $1, [$0]", "r,r,~{memory}"(ptr %5, i32 %6) #7, !srcloc !17
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_unlock() #0 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !srcloc !18
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_barrier() #0 {
  call void asm sideeffect "", "~{memory}"() #7, !srcloc !19
  ret void
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { noreturn nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 19.1.7 (3+b1)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = !{i64 2147749270}
!12 = !{i64 2147729911}
!13 = !{i64 222815}
!14 = !{i64 2147725230}
!15 = !{i64 2147726263}
!16 = !{i64 2147727777}
!17 = !{i64 2147733434}
!18 = !{i64 2147728026}
!19 = !{i64 322422}
