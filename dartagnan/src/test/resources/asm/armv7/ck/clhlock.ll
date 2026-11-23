; ModuleID = 'benchmarks/ck/clhlock.c'
source_filename = "benchmarks/ck/clhlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.ck_spinlock_clh = type { i32, ptr }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !21
@nodes = dso_local global ptr null, align 4, !dbg !42
@lock = dso_local global ptr null, align 4, !dbg !40
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !23
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/clhlock.c\00", align 1, !dbg !29
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !34

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !52 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !56, !DIExpression(), !57)
    #dbg_declare(ptr %3, !58, !DIExpression(), !59)
  %5 = load ptr, ptr %2, align 4, !dbg !60
  %6 = ptrtoint ptr %5 to i32, !dbg !61
  store i32 %6, ptr %3, align 4, !dbg !59
    #dbg_declare(ptr %4, !62, !DIExpression(), !63)
  %7 = load ptr, ptr @nodes, align 4, !dbg !64
  %8 = load i32, ptr %3, align 4, !dbg !65
  %9 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i32 %8, !dbg !64
  store ptr %9, ptr %4, align 4, !dbg !63
  %10 = load ptr, ptr %4, align 4, !dbg !66
  call void @ck_spinlock_clh_lock(ptr noundef @lock, ptr noundef %10), !dbg !67
  %11 = load i32, ptr @x, align 4, !dbg !68
  %12 = add nsw i32 %11, 1, !dbg !68
  store i32 %12, ptr @x, align 4, !dbg !68
  %13 = load i32, ptr @y, align 4, !dbg !69
  %14 = add nsw i32 %13, 1, !dbg !69
  store i32 %14, ptr @y, align 4, !dbg !69
  call void @ck_spinlock_clh_unlock(ptr noundef %4), !dbg !70
  ret ptr null, !dbg !71
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_clh_lock(ptr noundef %0, ptr noundef %1) #0 !dbg !72 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !76, !DIExpression(), !77)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !78, !DIExpression(), !79)
    #dbg_declare(ptr %5, !80, !DIExpression(), !81)
  %6 = load ptr, ptr %4, align 4, !dbg !82
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 0, !dbg !83
  store i32 1, ptr %7, align 4, !dbg !84
  call void @ck_pr_fence_store_atomic(), !dbg !85
  %8 = load ptr, ptr %3, align 4, !dbg !86
  %9 = load ptr, ptr %4, align 4, !dbg !87
  %10 = call ptr @ck_pr_fas_ptr(ptr noundef %8, ptr noundef %9), !dbg !88
  store ptr %10, ptr %5, align 4, !dbg !89
  %11 = load ptr, ptr %5, align 4, !dbg !90
  %12 = load ptr, ptr %4, align 4, !dbg !91
  %13 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %12, i32 0, i32 1, !dbg !92
  store ptr %11, ptr %13, align 4, !dbg !93
  call void @ck_pr_fence_load(), !dbg !94
  br label %14, !dbg !95

14:                                               ; preds = %19, %2
  %15 = load ptr, ptr %5, align 4, !dbg !96
  %16 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %15, i32 0, i32 0, !dbg !96
  %17 = call i32 @ck_pr_md_load_uint(ptr noundef %16), !dbg !96
  %18 = icmp eq i32 %17, 1, !dbg !97
  br i1 %18, label %19, label %20, !dbg !95

19:                                               ; preds = %14
  call void @ck_pr_stall(), !dbg !98
  br label %14, !dbg !95, !llvm.loop !99

20:                                               ; preds = %14
  call void @ck_pr_fence_lock(), !dbg !102
  ret void, !dbg !103
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_clh_unlock(ptr noundef %0) #0 !dbg !104 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !107, !DIExpression(), !108)
    #dbg_declare(ptr %3, !109, !DIExpression(), !110)
  %4 = load ptr, ptr %2, align 4, !dbg !111
  %5 = getelementptr inbounds ptr, ptr %4, i32 0, !dbg !111
  %6 = load ptr, ptr %5, align 4, !dbg !111
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 1, !dbg !112
  %8 = load ptr, ptr %7, align 4, !dbg !112
  store ptr %8, ptr %3, align 4, !dbg !113
  call void @ck_pr_fence_unlock(), !dbg !114
  %9 = load ptr, ptr %2, align 4, !dbg !115
  %10 = load ptr, ptr %9, align 4, !dbg !115
  %11 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %10, i32 0, i32 0, !dbg !115
  call void @ck_pr_md_store_uint(ptr noundef %11, i32 noundef 0), !dbg !115
  %12 = load ptr, ptr %3, align 4, !dbg !116
  %13 = load ptr, ptr %2, align 4, !dbg !117
  store ptr %12, ptr %13, align 4, !dbg !118
  ret void, !dbg !119
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !120 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.ck_spinlock_clh, align 4
  %5 = alloca ptr, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !123, !DIExpression(), !130)
    #dbg_declare(ptr %3, !131, !DIExpression(), !132)
    #dbg_declare(ptr %4, !133, !DIExpression(), !134)
  call void @ck_spinlock_clh_init(ptr noundef @lock, ptr noundef %4), !dbg !135
  %6 = call noalias ptr @malloc(i32 noundef 24) #6, !dbg !136
  store ptr %6, ptr @nodes, align 4, !dbg !137
  store i32 0, ptr %3, align 4, !dbg !138
  br label %7, !dbg !140

7:                                                ; preds = %14, %0
  %8 = load i32, ptr %3, align 4, !dbg !141
  %9 = icmp slt i32 %8, 3, !dbg !143
  br i1 %9, label %10, label %17, !dbg !144

10:                                               ; preds = %7
    #dbg_declare(ptr %5, !145, !DIExpression(), !147)
  %11 = load ptr, ptr @nodes, align 4, !dbg !148
  %12 = load i32, ptr %3, align 4, !dbg !149
  %13 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %11, i32 %12, !dbg !148
  call void @ck_spinlock_clh_init(ptr noundef %5, ptr noundef %13), !dbg !150
  br label %14, !dbg !151

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4, !dbg !152
  %16 = add nsw i32 %15, 1, !dbg !152
  store i32 %16, ptr %3, align 4, !dbg !152
  br label %7, !dbg !153, !llvm.loop !154

17:                                               ; preds = %7
  store i32 0, ptr %3, align 4, !dbg !156
  br label %18, !dbg !158

18:                                               ; preds = %30, %17
  %19 = load i32, ptr %3, align 4, !dbg !159
  %20 = icmp slt i32 %19, 3, !dbg !161
  br i1 %20, label %21, label %33, !dbg !162

21:                                               ; preds = %18
  %22 = load i32, ptr %3, align 4, !dbg !163
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !166
  %24 = load i32, ptr %3, align 4, !dbg !167
  %25 = inttoptr i32 %24 to ptr, !dbg !168
  %26 = call i32 @pthread_create(ptr noundef %23, ptr noundef null, ptr noundef @run, ptr noundef %25) #7, !dbg !169
  %27 = icmp ne i32 %26, 0, !dbg !170
  br i1 %27, label %28, label %29, !dbg !171

28:                                               ; preds = %21
  call void @exit(i32 noundef 1) #8, !dbg !172
  unreachable, !dbg !172

29:                                               ; preds = %21
  br label %30, !dbg !174

30:                                               ; preds = %29
  %31 = load i32, ptr %3, align 4, !dbg !175
  %32 = add nsw i32 %31, 1, !dbg !175
  store i32 %32, ptr %3, align 4, !dbg !175
  br label %18, !dbg !176, !llvm.loop !177

33:                                               ; preds = %18
  store i32 0, ptr %3, align 4, !dbg !179
  br label %34, !dbg !181

34:                                               ; preds = %45, %33
  %35 = load i32, ptr %3, align 4, !dbg !182
  %36 = icmp slt i32 %35, 3, !dbg !184
  br i1 %36, label %37, label %48, !dbg !185

37:                                               ; preds = %34
  %38 = load i32, ptr %3, align 4, !dbg !186
  %39 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %38, !dbg !189
  %40 = load i32, ptr %39, align 4, !dbg !189
  %41 = call i32 @pthread_join(i32 noundef %40, ptr noundef null), !dbg !190
  %42 = icmp ne i32 %41, 0, !dbg !191
  br i1 %42, label %43, label %44, !dbg !192

43:                                               ; preds = %37
  call void @exit(i32 noundef 1) #8, !dbg !193
  unreachable, !dbg !193

44:                                               ; preds = %37
  br label %45, !dbg !195

45:                                               ; preds = %44
  %46 = load i32, ptr %3, align 4, !dbg !196
  %47 = add nsw i32 %46, 1, !dbg !196
  store i32 %47, ptr %3, align 4, !dbg !196
  br label %34, !dbg !197, !llvm.loop !198

48:                                               ; preds = %34
  %49 = load i32, ptr @x, align 4, !dbg !200
  %50 = icmp eq i32 %49, 3, !dbg !200
  br i1 %50, label %51, label %55, !dbg !200

51:                                               ; preds = %48
  %52 = load i32, ptr @y, align 4, !dbg !200
  %53 = icmp eq i32 %52, 3, !dbg !200
  br i1 %53, label %54, label %55, !dbg !203

54:                                               ; preds = %51
  br label %56, !dbg !203

55:                                               ; preds = %51, %48
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !200
  unreachable, !dbg !200

56:                                               ; preds = %54
  %57 = load ptr, ptr @nodes, align 4, !dbg !204
  call void @free(ptr noundef %57) #7, !dbg !205
  ret i32 0, !dbg !206
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_clh_init(ptr noundef %0, ptr noundef %1) #0 !dbg !207 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !208, !DIExpression(), !209)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !210, !DIExpression(), !211)
  %5 = load ptr, ptr %4, align 4, !dbg !212
  %6 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %5, i32 0, i32 1, !dbg !213
  store ptr null, ptr %6, align 4, !dbg !214
  %7 = load ptr, ptr %4, align 4, !dbg !215
  %8 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i32 0, i32 0, !dbg !216
  store i32 0, ptr %8, align 4, !dbg !217
  %9 = load ptr, ptr %4, align 4, !dbg !218
  %10 = load ptr, ptr %3, align 4, !dbg !219
  store ptr %9, ptr %10, align 4, !dbg !220
  call void @ck_pr_barrier(), !dbg !221
  ret void, !dbg !222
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
define internal void @ck_pr_fence_store_atomic() #0 !dbg !223 {
  call void @ck_pr_fence_strict_store_atomic(), !dbg !227
  ret void, !dbg !227
}

; Function Attrs: noinline nounwind optnone
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !228 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !232, !DIExpression(), !233)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !234, !DIExpression(), !233)
    #dbg_declare(ptr %5, !235, !DIExpression(), !233)
  store ptr null, ptr %5, align 4, !dbg !233
    #dbg_declare(ptr %6, !236, !DIExpression(), !233)
  store ptr null, ptr %6, align 4, !dbg !233
  %7 = load ptr, ptr %5, align 4, !dbg !233
  %8 = load ptr, ptr %6, align 4, !dbg !233
  %9 = load ptr, ptr %3, align 4, !dbg !233
  %10 = load ptr, ptr %4, align 4, !dbg !233
  %11 = call { ptr, ptr } asm sideeffect "1:ldrex $0, [$2];strex $1, $3, [$2];cmp $1, #0;bne 1b;", "=&r,=&r,r,r,0,1,~{memory},~{cc}"(ptr %9, ptr %10, ptr %7, ptr %8) #7, !dbg !233, !srcloc !237
  %12 = extractvalue { ptr, ptr } %11, 0, !dbg !233
  %13 = extractvalue { ptr, ptr } %11, 1, !dbg !233
  store ptr %12, ptr %5, align 4, !dbg !233
  store ptr %13, ptr %6, align 4, !dbg !233
  %14 = load ptr, ptr %5, align 4, !dbg !233
  ret ptr %14, !dbg !233
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_load() #0 !dbg !238 {
  call void @ck_pr_fence_strict_load(), !dbg !239
  ret void, !dbg !239
}

; Function Attrs: noinline nounwind optnone
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !240 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !245, !DIExpression(), !246)
    #dbg_declare(ptr %3, !247, !DIExpression(), !246)
  store i32 0, ptr %3, align 4, !dbg !246
  %4 = load ptr, ptr %2, align 4, !dbg !246
  %5 = call i32 asm sideeffect "ldr $0, [$1];", "=r,r,~{memory}"(ptr %4) #7, !dbg !246, !srcloc !249
  store i32 %5, ptr %3, align 4, !dbg !246
  %6 = load i32, ptr %3, align 4, !dbg !246
  ret i32 %6, !dbg !246
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_stall() #0 !dbg !250 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !251, !srcloc !252
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_lock() #0 !dbg !254 {
  call void @ck_pr_fence_strict_lock(), !dbg !255
  ret void, !dbg !255
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_store_atomic() #0 !dbg !256 {
  call void asm sideeffect "dmb st", "r,~{memory}"(i32 0) #7, !dbg !257, !srcloc !258
  ret void, !dbg !257
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_load() #0 !dbg !259 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !dbg !260, !srcloc !261
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_lock() #0 !dbg !262 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !dbg !263, !srcloc !264
  ret void, !dbg !263
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_unlock() #0 !dbg !265 {
  call void @ck_pr_fence_strict_unlock(), !dbg !266
  ret void, !dbg !266
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !267 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !271, !DIExpression(), !272)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !273, !DIExpression(), !272)
  %5 = load ptr, ptr %3, align 4, !dbg !272
  %6 = load i32, ptr %4, align 4, !dbg !272
  call void asm sideeffect "str $1, [$0]", "r,r,~{memory}"(ptr %5, i32 %6) #7, !dbg !272, !srcloc !274
  ret void, !dbg !272
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !275 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !dbg !276, !srcloc !277
  ret void, !dbg !276
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_barrier() #0 !dbg !278 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !280, !srcloc !281
  ret void, !dbg !282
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

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!44, !45, !46, !47, !48, !49, !50}
!llvm.ident = !{!51}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/clhlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "0af09b1974609271dca9b2d2cb44f584")
!4 = !{!5, !8, !9, !18, !15}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 82, baseType: !7)
!6 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_clh_t", file: !11, line: 43, baseType: !12)
!11 = !DIFile(filename: "ck/include/spinlock/clh.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "322aa46b9b9d14e37fa2ad3ef8618ff8")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_clh", file: !11, line: 39, size: 64, elements: !13)
!13 = !{!14, !16}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !12, file: !11, line: 40, baseType: !15, size: 32)
!15 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "previous", scope: !12, file: !11, line: 41, baseType: !17, size: 32, offset: 32)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !19, line: 18, baseType: !15)
!19 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!20 = !{!0, !21, !23, !29, !34, !40, !42}
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !7, isLocal: false, isDefinition: true)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 248, elements: !27)
!26 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!27 = !{!28}
!28 = !DISubrange(count: 31)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 192, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 24)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 88, elements: !38)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !26)
!38 = !{!39}
!39 = !DISubrange(count: 11)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 11, type: !9, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 12, type: !9, isLocal: false, isDefinition: true)
!44 = !{i32 7, !"Dwarf Version", i32 5}
!45 = !{i32 2, !"Debug Info Version", i32 3}
!46 = !{i32 1, !"wchar_size", i32 4}
!47 = !{i32 1, !"min_enum_size", i32 4}
!48 = !{i32 8, !"PIC Level", i32 2}
!49 = !{i32 7, !"PIE Level", i32 2}
!50 = !{i32 7, !"frame-pointer", i32 2}
!51 = !{!"Debian clang version 19.1.7 (3+b1)"}
!52 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 14, type: !53, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !55)
!53 = !DISubroutineType(types: !54)
!54 = !{!8, !8}
!55 = !{}
!56 = !DILocalVariable(name: "arg", arg: 1, scope: !52, file: !3, line: 14, type: !8)
!57 = !DILocation(line: 14, column: 17, scope: !52)
!58 = !DILocalVariable(name: "tid", scope: !52, file: !3, line: 16, type: !5)
!59 = !DILocation(line: 16, column: 14, scope: !52)
!60 = !DILocation(line: 16, column: 32, scope: !52)
!61 = !DILocation(line: 16, column: 21, scope: !52)
!62 = !DILocalVariable(name: "thread_node", scope: !52, file: !3, line: 18, type: !9)
!63 = !DILocation(line: 18, column: 24, scope: !52)
!64 = !DILocation(line: 18, column: 39, scope: !52)
!65 = !DILocation(line: 18, column: 45, scope: !52)
!66 = !DILocation(line: 20, column: 33, scope: !52)
!67 = !DILocation(line: 20, column: 5, scope: !52)
!68 = !DILocation(line: 22, column: 6, scope: !52)
!69 = !DILocation(line: 23, column: 6, scope: !52)
!70 = !DILocation(line: 25, column: 5, scope: !52)
!71 = !DILocation(line: 27, column: 5, scope: !52)
!72 = distinct !DISubprogram(name: "ck_spinlock_clh_lock", scope: !11, file: !11, line: 69, type: !73, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !55)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !75, !17}
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!76 = !DILocalVariable(name: "queue", arg: 1, scope: !72, file: !11, line: 69, type: !75)
!77 = !DILocation(line: 69, column: 47, scope: !72)
!78 = !DILocalVariable(name: "thread", arg: 2, scope: !72, file: !11, line: 69, type: !17)
!79 = !DILocation(line: 69, column: 78, scope: !72)
!80 = !DILocalVariable(name: "previous", scope: !72, file: !11, line: 71, type: !17)
!81 = !DILocation(line: 71, column: 26, scope: !72)
!82 = !DILocation(line: 74, column: 2, scope: !72)
!83 = !DILocation(line: 74, column: 10, scope: !72)
!84 = !DILocation(line: 74, column: 15, scope: !72)
!85 = !DILocation(line: 75, column: 2, scope: !72)
!86 = !DILocation(line: 81, column: 27, scope: !72)
!87 = !DILocation(line: 81, column: 34, scope: !72)
!88 = !DILocation(line: 81, column: 13, scope: !72)
!89 = !DILocation(line: 81, column: 11, scope: !72)
!90 = !DILocation(line: 82, column: 21, scope: !72)
!91 = !DILocation(line: 82, column: 2, scope: !72)
!92 = !DILocation(line: 82, column: 10, scope: !72)
!93 = !DILocation(line: 82, column: 19, scope: !72)
!94 = !DILocation(line: 85, column: 2, scope: !72)
!95 = !DILocation(line: 86, column: 2, scope: !72)
!96 = !DILocation(line: 86, column: 9, scope: !72)
!97 = !DILocation(line: 86, column: 42, scope: !72)
!98 = !DILocation(line: 87, column: 3, scope: !72)
!99 = distinct !{!99, !95, !100, !101}
!100 = !DILocation(line: 87, column: 15, scope: !72)
!101 = !{!"llvm.loop.mustprogress"}
!102 = !DILocation(line: 89, column: 2, scope: !72)
!103 = !DILocation(line: 90, column: 2, scope: !72)
!104 = distinct !DISubprogram(name: "ck_spinlock_clh_unlock", scope: !11, file: !11, line: 94, type: !105, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !55)
!105 = !DISubroutineType(types: !106)
!106 = !{null, !75}
!107 = !DILocalVariable(name: "thread", arg: 1, scope: !104, file: !11, line: 94, type: !75)
!108 = !DILocation(line: 94, column: 49, scope: !104)
!109 = !DILocalVariable(name: "previous", scope: !104, file: !11, line: 96, type: !17)
!110 = !DILocation(line: 96, column: 26, scope: !104)
!111 = !DILocation(line: 105, column: 13, scope: !104)
!112 = !DILocation(line: 105, column: 24, scope: !104)
!113 = !DILocation(line: 105, column: 11, scope: !104)
!114 = !DILocation(line: 110, column: 2, scope: !104)
!115 = !DILocation(line: 111, column: 2, scope: !104)
!116 = !DILocation(line: 118, column: 12, scope: !104)
!117 = !DILocation(line: 118, column: 3, scope: !104)
!118 = !DILocation(line: 118, column: 10, scope: !104)
!119 = !DILocation(line: 119, column: 2, scope: !104)
!120 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 30, type: !121, scopeLine: 31, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !55)
!121 = !DISubroutineType(types: !122)
!122 = !{!7}
!123 = !DILocalVariable(name: "threads", scope: !120, file: !3, line: 32, type: !124)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 96, elements: !128)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !126, line: 27, baseType: !127)
!126 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!127 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!128 = !{!129}
!129 = !DISubrange(count: 3)
!130 = !DILocation(line: 32, column: 15, scope: !120)
!131 = !DILocalVariable(name: "i", scope: !120, file: !3, line: 33, type: !7)
!132 = !DILocation(line: 33, column: 9, scope: !120)
!133 = !DILocalVariable(name: "unowned", scope: !120, file: !3, line: 35, type: !10)
!134 = !DILocation(line: 35, column: 23, scope: !120)
!135 = !DILocation(line: 36, column: 5, scope: !120)
!136 = !DILocation(line: 38, column: 34, scope: !120)
!137 = !DILocation(line: 38, column: 11, scope: !120)
!138 = !DILocation(line: 39, column: 12, scope: !139)
!139 = distinct !DILexicalBlock(scope: !120, file: !3, line: 39, column: 5)
!140 = !DILocation(line: 39, column: 10, scope: !139)
!141 = !DILocation(line: 39, column: 17, scope: !142)
!142 = distinct !DILexicalBlock(scope: !139, file: !3, line: 39, column: 5)
!143 = !DILocation(line: 39, column: 19, scope: !142)
!144 = !DILocation(line: 39, column: 5, scope: !139)
!145 = !DILocalVariable(name: "ptr", scope: !146, file: !3, line: 41, type: !9)
!146 = distinct !DILexicalBlock(scope: !142, file: !3, line: 40, column: 5)
!147 = !DILocation(line: 41, column: 28, scope: !146)
!148 = !DILocation(line: 42, column: 37, scope: !146)
!149 = !DILocation(line: 42, column: 43, scope: !146)
!150 = !DILocation(line: 42, column: 9, scope: !146)
!151 = !DILocation(line: 43, column: 5, scope: !146)
!152 = !DILocation(line: 39, column: 32, scope: !142)
!153 = !DILocation(line: 39, column: 5, scope: !142)
!154 = distinct !{!154, !144, !155, !101}
!155 = !DILocation(line: 43, column: 5, scope: !139)
!156 = !DILocation(line: 45, column: 12, scope: !157)
!157 = distinct !DILexicalBlock(scope: !120, file: !3, line: 45, column: 5)
!158 = !DILocation(line: 45, column: 10, scope: !157)
!159 = !DILocation(line: 45, column: 17, scope: !160)
!160 = distinct !DILexicalBlock(scope: !157, file: !3, line: 45, column: 5)
!161 = !DILocation(line: 45, column: 19, scope: !160)
!162 = !DILocation(line: 45, column: 5, scope: !157)
!163 = !DILocation(line: 47, column: 37, scope: !164)
!164 = distinct !DILexicalBlock(scope: !165, file: !3, line: 47, column: 13)
!165 = distinct !DILexicalBlock(scope: !160, file: !3, line: 46, column: 5)
!166 = !DILocation(line: 47, column: 29, scope: !164)
!167 = !DILocation(line: 47, column: 69, scope: !164)
!168 = !DILocation(line: 47, column: 52, scope: !164)
!169 = !DILocation(line: 47, column: 13, scope: !164)
!170 = !DILocation(line: 47, column: 72, scope: !164)
!171 = !DILocation(line: 47, column: 13, scope: !165)
!172 = !DILocation(line: 49, column: 13, scope: !173)
!173 = distinct !DILexicalBlock(scope: !164, file: !3, line: 48, column: 9)
!174 = !DILocation(line: 51, column: 5, scope: !165)
!175 = !DILocation(line: 45, column: 32, scope: !160)
!176 = !DILocation(line: 45, column: 5, scope: !160)
!177 = distinct !{!177, !162, !178, !101}
!178 = !DILocation(line: 51, column: 5, scope: !157)
!179 = !DILocation(line: 53, column: 12, scope: !180)
!180 = distinct !DILexicalBlock(scope: !120, file: !3, line: 53, column: 5)
!181 = !DILocation(line: 53, column: 10, scope: !180)
!182 = !DILocation(line: 53, column: 17, scope: !183)
!183 = distinct !DILexicalBlock(scope: !180, file: !3, line: 53, column: 5)
!184 = !DILocation(line: 53, column: 19, scope: !183)
!185 = !DILocation(line: 53, column: 5, scope: !180)
!186 = !DILocation(line: 55, column: 34, scope: !187)
!187 = distinct !DILexicalBlock(scope: !188, file: !3, line: 55, column: 13)
!188 = distinct !DILexicalBlock(scope: !183, file: !3, line: 54, column: 5)
!189 = !DILocation(line: 55, column: 26, scope: !187)
!190 = !DILocation(line: 55, column: 13, scope: !187)
!191 = !DILocation(line: 55, column: 44, scope: !187)
!192 = !DILocation(line: 55, column: 13, scope: !188)
!193 = !DILocation(line: 57, column: 13, scope: !194)
!194 = distinct !DILexicalBlock(scope: !187, file: !3, line: 56, column: 9)
!195 = !DILocation(line: 59, column: 5, scope: !188)
!196 = !DILocation(line: 53, column: 32, scope: !183)
!197 = !DILocation(line: 53, column: 5, scope: !183)
!198 = distinct !{!198, !185, !199, !101}
!199 = !DILocation(line: 59, column: 5, scope: !180)
!200 = !DILocation(line: 61, column: 5, scope: !201)
!201 = distinct !DILexicalBlock(scope: !202, file: !3, line: 61, column: 5)
!202 = distinct !DILexicalBlock(scope: !120, file: !3, line: 61, column: 5)
!203 = !DILocation(line: 61, column: 5, scope: !202)
!204 = !DILocation(line: 63, column: 10, scope: !120)
!205 = !DILocation(line: 63, column: 5, scope: !120)
!206 = !DILocation(line: 65, column: 5, scope: !120)
!207 = distinct !DISubprogram(name: "ck_spinlock_clh_init", scope: !11, file: !11, line: 46, type: !73, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !55)
!208 = !DILocalVariable(name: "lock", arg: 1, scope: !207, file: !11, line: 46, type: !75)
!209 = !DILocation(line: 46, column: 47, scope: !207)
!210 = !DILocalVariable(name: "unowned", arg: 2, scope: !207, file: !11, line: 46, type: !17)
!211 = !DILocation(line: 46, column: 77, scope: !207)
!212 = !DILocation(line: 49, column: 2, scope: !207)
!213 = !DILocation(line: 49, column: 11, scope: !207)
!214 = !DILocation(line: 49, column: 20, scope: !207)
!215 = !DILocation(line: 50, column: 2, scope: !207)
!216 = !DILocation(line: 50, column: 11, scope: !207)
!217 = !DILocation(line: 50, column: 16, scope: !207)
!218 = !DILocation(line: 51, column: 10, scope: !207)
!219 = !DILocation(line: 51, column: 3, scope: !207)
!220 = !DILocation(line: 51, column: 8, scope: !207)
!221 = !DILocation(line: 52, column: 2, scope: !207)
!222 = !DILocation(line: 53, column: 2, scope: !207)
!223 = distinct !DISubprogram(name: "ck_pr_fence_store_atomic", scope: !224, file: !224, line: 112, type: !225, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!224 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!225 = !DISubroutineType(types: !226)
!226 = !{null}
!227 = !DILocation(line: 112, column: 1, scope: !223)
!228 = distinct !DISubprogram(name: "ck_pr_fas_ptr", scope: !229, file: !229, line: 415, type: !230, scopeLine: 415, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !55)
!229 = !DIFile(filename: "ck/include/gcc/arm/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "f3f9fb174933d4f9d5af6678feea8d14")
!230 = !DISubroutineType(types: !231)
!231 = !{!8, !8, !8}
!232 = !DILocalVariable(name: "target", arg: 1, scope: !228, file: !229, line: 415, type: !8)
!233 = !DILocation(line: 415, column: 1, scope: !228)
!234 = !DILocalVariable(name: "v", arg: 2, scope: !228, file: !229, line: 415, type: !8)
!235 = !DILocalVariable(name: "previous", scope: !228, file: !229, line: 415, type: !8)
!236 = !DILocalVariable(name: "tmp", scope: !228, file: !229, line: 415, type: !8)
!237 = !{i64 2147749306}
!238 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !224, file: !224, line: 116, type: !225, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!239 = !DILocation(line: 116, column: 1, scope: !238)
!240 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !229, file: !229, line: 127, type: !241, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !55)
!241 = !DISubroutineType(types: !242)
!242 = !{!15, !243}
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !244, size: 32)
!244 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!245 = !DILocalVariable(name: "target", arg: 1, scope: !240, file: !229, line: 127, type: !243)
!246 = !DILocation(line: 127, column: 1, scope: !240)
!247 = !DILocalVariable(name: "r", scope: !240, file: !229, line: 127, type: !248)
!248 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!249 = !{i64 2147729947}
!250 = distinct !DISubprogram(name: "ck_pr_stall", scope: !229, file: !229, line: 50, type: !225, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!251 = !DILocation(line: 53, column: 2, scope: !250)
!252 = !{i64 222851}
!253 = !DILocation(line: 54, column: 2, scope: !250)
!254 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !224, file: !224, line: 122, type: !225, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!255 = !DILocation(line: 122, column: 1, scope: !254)
!256 = distinct !DISubprogram(name: "ck_pr_fence_strict_store_atomic", scope: !229, file: !229, line: 88, type: !225, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!257 = !DILocation(line: 88, column: 1, scope: !256)
!258 = !{i64 2147725266}
!259 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !229, file: !229, line: 92, type: !225, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!260 = !DILocation(line: 92, column: 1, scope: !259)
!261 = !{i64 2147726299}
!262 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !229, file: !229, line: 98, type: !225, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!263 = !DILocation(line: 98, column: 1, scope: !262)
!264 = !{i64 2147727813}
!265 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !224, file: !224, line: 123, type: !225, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!266 = !DILocation(line: 123, column: 1, scope: !265)
!267 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !229, file: !229, line: 176, type: !268, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !55)
!268 = !DISubroutineType(types: !269)
!269 = !{null, !270, !15}
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!271 = !DILocalVariable(name: "target", arg: 1, scope: !267, file: !229, line: 176, type: !270)
!272 = !DILocation(line: 176, column: 1, scope: !267)
!273 = !DILocalVariable(name: "v", arg: 2, scope: !267, file: !229, line: 176, type: !15)
!274 = !{i64 2147733470}
!275 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !229, file: !229, line: 99, type: !225, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!276 = !DILocation(line: 99, column: 1, scope: !275)
!277 = !{i64 2147728062}
!278 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !279, file: !279, line: 37, type: !225, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!279 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!280 = !DILocation(line: 40, column: 2, scope: !278)
!281 = !{i64 322458}
!282 = !DILocation(line: 41, column: 2, scope: !278)
