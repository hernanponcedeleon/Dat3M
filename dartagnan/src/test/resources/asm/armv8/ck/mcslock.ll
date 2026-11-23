; ModuleID = 'benchmarks/ck/mcslock.c'
source_filename = "benchmarks/ck/mcslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_mcs = type { i32, ptr }

@lock = dso_local global ptr null, align 8, !dbg !0
@x = dso_local global i32 0, align 4, !dbg !25
@y = dso_local global i32 0, align 4, !dbg !28
@nodes = dso_local global ptr null, align 8, !dbg !47
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !30
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/mcslock.c\00", align 1, !dbg !36
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !41

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !57 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !61, !DIExpression(), !62)
    #dbg_declare(ptr %3, !63, !DIExpression(), !64)
  %5 = load ptr, ptr %2, align 8, !dbg !65
  %6 = ptrtoint ptr %5 to i64, !dbg !66
  store i64 %6, ptr %3, align 8, !dbg !64
    #dbg_declare(ptr %4, !67, !DIExpression(), !68)
  %7 = load ptr, ptr @nodes, align 8, !dbg !69
  %8 = load i64, ptr %3, align 8, !dbg !70
  %9 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %7, i64 %8, !dbg !69
  store ptr %9, ptr %4, align 8, !dbg !68
  %10 = load ptr, ptr %4, align 8, !dbg !71
  call void @ck_spinlock_mcs_lock(ptr noundef @lock, ptr noundef %10), !dbg !72
  %11 = load i32, ptr @x, align 4, !dbg !73
  %12 = add nsw i32 %11, 1, !dbg !73
  store i32 %12, ptr @x, align 4, !dbg !73
  %13 = load i32, ptr @y, align 4, !dbg !74
  %14 = add nsw i32 %13, 1, !dbg !74
  store i32 %14, ptr @y, align 4, !dbg !74
  %15 = load ptr, ptr %4, align 8, !dbg !75
  call void @ck_spinlock_mcs_unlock(ptr noundef @lock, ptr noundef %15), !dbg !76
  ret ptr null, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_mcs_lock(ptr noundef %0, ptr noundef %1) #0 !dbg !78 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !82, !DIExpression(), !83)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !84, !DIExpression(), !85)
    #dbg_declare(ptr %5, !86, !DIExpression(), !87)
  %6 = load ptr, ptr %4, align 8, !dbg !88
  %7 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %6, i32 0, i32 0, !dbg !89
  store i32 1, ptr %7, align 8, !dbg !90
  %8 = load ptr, ptr %4, align 8, !dbg !91
  %9 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %8, i32 0, i32 1, !dbg !92
  store ptr null, ptr %9, align 8, !dbg !93
  call void @ck_pr_fence_store_atomic(), !dbg !94
  %10 = load ptr, ptr %3, align 8, !dbg !95
  %11 = load ptr, ptr %4, align 8, !dbg !96
  %12 = call ptr @ck_pr_fas_ptr(ptr noundef %10, ptr noundef %11), !dbg !97
  store ptr %12, ptr %5, align 8, !dbg !98
  %13 = load ptr, ptr %5, align 8, !dbg !99
  %14 = icmp ne ptr %13, null, !dbg !101
  br i1 %14, label %15, label %26, !dbg !102

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 8, !dbg !103
  %17 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %16, i32 0, i32 1, !dbg !103
  %18 = load ptr, ptr %4, align 8, !dbg !103
  call void @ck_pr_md_store_ptr(ptr noundef %17, ptr noundef %18), !dbg !103
  br label %19, !dbg !105

19:                                               ; preds = %24, %15
  %20 = load ptr, ptr %4, align 8, !dbg !106
  %21 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %20, i32 0, i32 0, !dbg !106
  %22 = call i32 @ck_pr_md_load_uint(ptr noundef %21), !dbg !106
  %23 = icmp eq i32 %22, 1, !dbg !107
  br i1 %23, label %24, label %25, !dbg !105

24:                                               ; preds = %19
  call void @ck_pr_stall(), !dbg !108
  br label %19, !dbg !105, !llvm.loop !109

25:                                               ; preds = %19
  br label %26, !dbg !112

26:                                               ; preds = %25, %2
  call void @ck_pr_fence_lock(), !dbg !113
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_mcs_unlock(ptr noundef %0, ptr noundef %1) #0 !dbg !115 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !116, !DIExpression(), !117)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !118, !DIExpression(), !119)
    #dbg_declare(ptr %5, !120, !DIExpression(), !121)
  call void @ck_pr_fence_unlock(), !dbg !122
  %6 = load ptr, ptr %4, align 8, !dbg !123
  %7 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %6, i32 0, i32 1, !dbg !123
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !123
  store ptr %8, ptr %5, align 8, !dbg !124
  %9 = load ptr, ptr %5, align 8, !dbg !125
  %10 = icmp eq ptr %9, null, !dbg !127
  br i1 %10, label %11, label %33, !dbg !128

11:                                               ; preds = %2
  %12 = load ptr, ptr %3, align 8, !dbg !129
  %13 = call ptr @ck_pr_md_load_ptr(ptr noundef %12), !dbg !129
  %14 = load ptr, ptr %4, align 8, !dbg !132
  %15 = icmp eq ptr %13, %14, !dbg !133
  br i1 %15, label %16, label %23, !dbg !134

16:                                               ; preds = %11
  %17 = load ptr, ptr %3, align 8, !dbg !135
  %18 = load ptr, ptr %4, align 8, !dbg !136
  %19 = call i1 @ck_pr_cas_ptr(ptr noundef %17, ptr noundef %18, ptr noundef null), !dbg !137
  %20 = zext i1 %19 to i32, !dbg !137
  %21 = icmp eq i32 %20, 1, !dbg !138
  br i1 %21, label %22, label %23, !dbg !139

22:                                               ; preds = %16
  br label %36, !dbg !140

23:                                               ; preds = %16, %11
  br label %24, !dbg !142

24:                                               ; preds = %31, %23
  %25 = load ptr, ptr %4, align 8, !dbg !143
  %26 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %25, i32 0, i32 1, !dbg !143
  %27 = call ptr @ck_pr_md_load_ptr(ptr noundef %26), !dbg !143
  store ptr %27, ptr %5, align 8, !dbg !147
  %28 = load ptr, ptr %5, align 8, !dbg !148
  %29 = icmp ne ptr %28, null, !dbg !150
  br i1 %29, label %30, label %31, !dbg !151

30:                                               ; preds = %24
  br label %32, !dbg !152

31:                                               ; preds = %24
  call void @ck_pr_stall(), !dbg !153
  br label %24, !dbg !154, !llvm.loop !155

32:                                               ; preds = %30
  br label %33, !dbg !158

33:                                               ; preds = %32, %2
  %34 = load ptr, ptr %5, align 8, !dbg !159
  %35 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %34, i32 0, i32 0, !dbg !159
  call void @ck_pr_md_store_uint(ptr noundef %35, i32 noundef 0), !dbg !159
  br label %36, !dbg !160

36:                                               ; preds = %33, %22
  ret void, !dbg !161
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !162 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !165, !DIExpression(), !171)
    #dbg_declare(ptr %3, !172, !DIExpression(), !173)
  %4 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !174
  store ptr %4, ptr @nodes, align 8, !dbg !175
  %5 = load ptr, ptr @nodes, align 8, !dbg !176
  %6 = icmp eq ptr %5, null, !dbg !178
  br i1 %6, label %7, label %8, !dbg !179

7:                                                ; preds = %0
  call void @exit(i32 noundef 1) #7, !dbg !180
  unreachable, !dbg !180

8:                                                ; preds = %0
  store ptr null, ptr @lock, align 8, !dbg !182
  store i32 0, ptr %3, align 4, !dbg !183
  br label %9, !dbg !185

9:                                                ; preds = %24, %8
  %10 = load i32, ptr %3, align 4, !dbg !186
  %11 = icmp slt i32 %10, 2, !dbg !188
  br i1 %11, label %12, label %27, !dbg !189

12:                                               ; preds = %9
  %13 = load i32, ptr %3, align 4, !dbg !190
  %14 = sext i32 %13 to i64, !dbg !193
  %15 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %14, !dbg !193
  %16 = load i32, ptr %3, align 4, !dbg !194
  %17 = sext i32 %16 to i64, !dbg !195
  %18 = inttoptr i64 %17 to ptr, !dbg !196
  %19 = call i32 @pthread_create(ptr noundef %15, ptr noundef null, ptr noundef @run, ptr noundef %18) #8, !dbg !197
  %20 = icmp ne i32 %19, 0, !dbg !198
  br i1 %20, label %21, label %23, !dbg !199

21:                                               ; preds = %12
  %22 = load ptr, ptr @nodes, align 8, !dbg !200
  call void @free(ptr noundef %22) #8, !dbg !202
  call void @exit(i32 noundef 1) #7, !dbg !203
  unreachable, !dbg !203

23:                                               ; preds = %12
  br label %24, !dbg !204

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !205
  %26 = add nsw i32 %25, 1, !dbg !205
  store i32 %26, ptr %3, align 4, !dbg !205
  br label %9, !dbg !206, !llvm.loop !207

27:                                               ; preds = %9
  store i32 0, ptr %3, align 4, !dbg !209
  br label %28, !dbg !211

28:                                               ; preds = %41, %27
  %29 = load i32, ptr %3, align 4, !dbg !212
  %30 = icmp slt i32 %29, 2, !dbg !214
  br i1 %30, label %31, label %44, !dbg !215

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !216
  %33 = sext i32 %32 to i64, !dbg !219
  %34 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %33, !dbg !219
  %35 = load i64, ptr %34, align 8, !dbg !219
  %36 = call i32 @pthread_join(i64 noundef %35, ptr noundef null), !dbg !220
  %37 = icmp ne i32 %36, 0, !dbg !221
  br i1 %37, label %38, label %40, !dbg !222

38:                                               ; preds = %31
  %39 = load ptr, ptr @nodes, align 8, !dbg !223
  call void @free(ptr noundef %39) #8, !dbg !225
  call void @exit(i32 noundef 1) #7, !dbg !226
  unreachable, !dbg !226

40:                                               ; preds = %31
  br label %41, !dbg !227

41:                                               ; preds = %40
  %42 = load i32, ptr %3, align 4, !dbg !228
  %43 = add nsw i32 %42, 1, !dbg !228
  store i32 %43, ptr %3, align 4, !dbg !228
  br label %28, !dbg !229, !llvm.loop !230

44:                                               ; preds = %28
  %45 = load i32, ptr @x, align 4, !dbg !232
  %46 = icmp eq i32 %45, 2, !dbg !232
  br i1 %46, label %47, label %51, !dbg !232

47:                                               ; preds = %44
  %48 = load i32, ptr @y, align 4, !dbg !232
  %49 = icmp eq i32 %48, 2, !dbg !232
  br i1 %49, label %50, label %51, !dbg !235

50:                                               ; preds = %47
  br label %52, !dbg !235

51:                                               ; preds = %47, %44
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !232
  unreachable, !dbg !232

52:                                               ; preds = %50
  %53 = load ptr, ptr @nodes, align 8, !dbg !236
  call void @free(ptr noundef %53) #8, !dbg !237
  ret i32 0, !dbg !238
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #2

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store_atomic() #0 !dbg !239 {
  call void @ck_pr_fence_strict_store_atomic(), !dbg !243
  ret void, !dbg !243
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !244 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !248, !DIExpression(), !249)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !250, !DIExpression(), !249)
    #dbg_declare(ptr %5, !251, !DIExpression(), !249)
    #dbg_declare(ptr %6, !252, !DIExpression(), !249)
  %7 = load ptr, ptr %3, align 8, !dbg !249
  %8 = load ptr, ptr %4, align 8, !dbg !249
  %9 = call { ptr, ptr } asm sideeffect "1:ldxr $0, [$2]\0Astxr ${1:w}, $3, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, ptr %8) #8, !dbg !249, !srcloc !253
  %10 = extractvalue { ptr, ptr } %9, 0, !dbg !249
  %11 = extractvalue { ptr, ptr } %9, 1, !dbg !249
  store ptr %10, ptr %5, align 8, !dbg !249
  store ptr %11, ptr %6, align 8, !dbg !249
  %12 = load ptr, ptr %5, align 8, !dbg !249
  ret ptr %12, !dbg !249
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !254 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !258, !DIExpression(), !259)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !260, !DIExpression(), !259)
  %5 = load ptr, ptr %3, align 8, !dbg !259
  %6 = load ptr, ptr %3, align 8, !dbg !259
  %7 = load ptr, ptr %4, align 8, !dbg !259
  call void asm sideeffect "str $2, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(ptr) %5, ptr %6, ptr %7) #8, !dbg !259, !srcloc !261
  ret void, !dbg !259
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !262 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !267, !DIExpression(), !268)
    #dbg_declare(ptr %3, !269, !DIExpression(), !268)
  store i64 0, ptr %3, align 8, !dbg !268
  %4 = load ptr, ptr %2, align 8, !dbg !268
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #8, !dbg !268, !srcloc !270
  store i64 %5, ptr %3, align 8, !dbg !268
  %6 = load i64, ptr %3, align 8, !dbg !268
  %7 = trunc i64 %6 to i32, !dbg !268
  ret i32 %7, !dbg !268
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !271 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !272, !srcloc !273
  ret void, !dbg !274
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !275 {
  call void @ck_pr_fence_strict_lock(), !dbg !276
  ret void, !dbg !276
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store_atomic() #0 !dbg !277 {
  call void asm sideeffect "dmb ishst", "r,~{memory}"(i32 0) #8, !dbg !278, !srcloc !279
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !280 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #8, !dbg !281, !srcloc !282
  ret void, !dbg !281
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !283 {
  call void @ck_pr_fence_strict_unlock(), !dbg !284
  ret void, !dbg !284
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !285 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !288, !DIExpression(), !289)
    #dbg_declare(ptr %3, !290, !DIExpression(), !289)
  store i64 0, ptr %3, align 8, !dbg !289
  %4 = load ptr, ptr %2, align 8, !dbg !289
  %5 = call i64 asm sideeffect "ldr $0, [$1]\0A", "=r,r,~{memory}"(ptr %4) #8, !dbg !289, !srcloc !291
  store i64 %5, ptr %3, align 8, !dbg !289
  %6 = load i64, ptr %3, align 8, !dbg !289
  %7 = inttoptr i64 %6 to ptr, !dbg !289
  ret ptr %7, !dbg !289
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_ptr(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !292 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !296, !DIExpression(), !297)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !298, !DIExpression(), !297)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !299, !DIExpression(), !297)
    #dbg_declare(ptr %7, !300, !DIExpression(), !297)
    #dbg_declare(ptr %8, !301, !DIExpression(), !297)
  %9 = load ptr, ptr %4, align 8, !dbg !297
  %10 = load ptr, ptr %6, align 8, !dbg !297
  %11 = load ptr, ptr %5, align 8, !dbg !297
  %12 = call { ptr, ptr } asm sideeffect "1:ldxr $0, [$2]\0Acmp  $0, $4\0Ab.ne 2f\0Astxr ${1:w}, $3, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %9, ptr %10, ptr %11) #8, !dbg !297, !srcloc !302
  %13 = extractvalue { ptr, ptr } %12, 0, !dbg !297
  %14 = extractvalue { ptr, ptr } %12, 1, !dbg !297
  store ptr %13, ptr %7, align 8, !dbg !297
  store ptr %14, ptr %8, align 8, !dbg !297
  %15 = load ptr, ptr %7, align 8, !dbg !297
  %16 = load ptr, ptr %5, align 8, !dbg !297
  %17 = icmp eq ptr %15, %16, !dbg !297
  ret i1 %17, !dbg !297
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !303 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !306, !DIExpression(), !307)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !308, !DIExpression(), !307)
  %5 = load ptr, ptr %3, align 8, !dbg !307
  %6 = load ptr, ptr %3, align 8, !dbg !307
  %7 = load i32, ptr %4, align 4, !dbg !307
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #8, !dbg !307, !srcloc !309
  ret void, !dbg !307
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !310 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #8, !dbg !311, !srcloc !312
  ret void, !dbg !311
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!49, !50, !51, !52, !53, !54, !55}
!llvm.ident = !{!56}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 10, type: !9, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4d52312d3fd6710159db4cbd2182b2bc")
!4 = !{!5, !6, !9, !17, !20, !15, !11, !23}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !7, line: 76, baseType: !8)
!7 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!8 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_mcs_t", file: !10, line: 42, baseType: !11)
!10 = !DIFile(filename: "ck/include/spinlock/mcs.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "027f57d568cbbfbb353298638ea153e7")
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_mcs", file: !10, line: 38, size: 128, elements: !13)
!13 = !{!14, !16}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !12, file: !10, line: 39, baseType: !15, size: 32)
!15 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !12, file: !10, line: 40, baseType: !11, size: 64, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !18, line: 18, baseType: !19)
!18 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!19 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!24 = !{!0, !25, !28, !30, !36, !41, !47}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 13, type: !27, isLocal: false, isDefinition: true)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 13, type: !27, isLocal: false, isDefinition: true)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 248, elements: !34)
!33 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!34 = !{!35}
!35 = !DISubrange(count: 31)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 192, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 24)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 88, elements: !45)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!45 = !{!46}
!46 = !DISubrange(count: 11)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 11, type: !9, isLocal: false, isDefinition: true)
!49 = !{i32 7, !"Dwarf Version", i32 5}
!50 = !{i32 2, !"Debug Info Version", i32 3}
!51 = !{i32 1, !"wchar_size", i32 4}
!52 = !{i32 8, !"PIC Level", i32 2}
!53 = !{i32 7, !"PIE Level", i32 2}
!54 = !{i32 7, !"uwtable", i32 2}
!55 = !{i32 7, !"frame-pointer", i32 1}
!56 = !{!"Debian clang version 19.1.7 (3+b1)"}
!57 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 15, type: !58, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !60)
!58 = !DISubroutineType(types: !59)
!59 = !{!5, !5}
!60 = !{}
!61 = !DILocalVariable(name: "arg", arg: 1, scope: !57, file: !3, line: 15, type: !5)
!62 = !DILocation(line: 15, column: 17, scope: !57)
!63 = !DILocalVariable(name: "tid", scope: !57, file: !3, line: 18, type: !6)
!64 = !DILocation(line: 18, column: 14, scope: !57)
!65 = !DILocation(line: 18, column: 31, scope: !57)
!66 = !DILocation(line: 18, column: 21, scope: !57)
!67 = !DILocalVariable(name: "thread_node", scope: !57, file: !3, line: 20, type: !9)
!68 = !DILocation(line: 20, column: 23, scope: !57)
!69 = !DILocation(line: 20, column: 38, scope: !57)
!70 = !DILocation(line: 20, column: 44, scope: !57)
!71 = !DILocation(line: 22, column: 33, scope: !57)
!72 = !DILocation(line: 22, column: 5, scope: !57)
!73 = !DILocation(line: 24, column: 6, scope: !57)
!74 = !DILocation(line: 25, column: 6, scope: !57)
!75 = !DILocation(line: 27, column: 35, scope: !57)
!76 = !DILocation(line: 27, column: 5, scope: !57)
!77 = !DILocation(line: 29, column: 5, scope: !57)
!78 = distinct !DISubprogram(name: "ck_spinlock_mcs_lock", scope: !10, file: !10, line: 82, type: !79, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!79 = !DISubroutineType(types: !80)
!80 = !{null, !81, !11}
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!82 = !DILocalVariable(name: "queue", arg: 1, scope: !78, file: !10, line: 82, type: !81)
!83 = !DILocation(line: 82, column: 47, scope: !78)
!84 = !DILocalVariable(name: "node", arg: 2, scope: !78, file: !10, line: 83, type: !11)
!85 = !DILocation(line: 83, column: 29, scope: !78)
!86 = !DILocalVariable(name: "previous", scope: !78, file: !10, line: 85, type: !11)
!87 = !DILocation(line: 85, column: 26, scope: !78)
!88 = !DILocation(line: 91, column: 2, scope: !78)
!89 = !DILocation(line: 91, column: 8, scope: !78)
!90 = !DILocation(line: 91, column: 15, scope: !78)
!91 = !DILocation(line: 92, column: 2, scope: !78)
!92 = !DILocation(line: 92, column: 8, scope: !78)
!93 = !DILocation(line: 92, column: 13, scope: !78)
!94 = !DILocation(line: 93, column: 2, scope: !78)
!95 = !DILocation(line: 100, column: 27, scope: !78)
!96 = !DILocation(line: 100, column: 34, scope: !78)
!97 = !DILocation(line: 100, column: 13, scope: !78)
!98 = !DILocation(line: 100, column: 11, scope: !78)
!99 = !DILocation(line: 101, column: 6, scope: !100)
!100 = distinct !DILexicalBlock(scope: !78, file: !10, line: 101, column: 6)
!101 = !DILocation(line: 101, column: 15, scope: !100)
!102 = !DILocation(line: 101, column: 6, scope: !78)
!103 = !DILocation(line: 106, column: 3, scope: !104)
!104 = distinct !DILexicalBlock(scope: !100, file: !10, line: 101, column: 24)
!105 = !DILocation(line: 107, column: 3, scope: !104)
!106 = !DILocation(line: 107, column: 10, scope: !104)
!107 = !DILocation(line: 107, column: 41, scope: !104)
!108 = !DILocation(line: 108, column: 4, scope: !104)
!109 = distinct !{!109, !105, !110, !111}
!110 = !DILocation(line: 108, column: 16, scope: !104)
!111 = !{!"llvm.loop.mustprogress"}
!112 = !DILocation(line: 109, column: 2, scope: !104)
!113 = !DILocation(line: 111, column: 2, scope: !78)
!114 = !DILocation(line: 112, column: 2, scope: !78)
!115 = distinct !DISubprogram(name: "ck_spinlock_mcs_unlock", scope: !10, file: !10, line: 116, type: !79, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!116 = !DILocalVariable(name: "queue", arg: 1, scope: !115, file: !10, line: 116, type: !81)
!117 = !DILocation(line: 116, column: 49, scope: !115)
!118 = !DILocalVariable(name: "node", arg: 2, scope: !115, file: !10, line: 117, type: !11)
!119 = !DILocation(line: 117, column: 29, scope: !115)
!120 = !DILocalVariable(name: "next", scope: !115, file: !10, line: 119, type: !11)
!121 = !DILocation(line: 119, column: 26, scope: !115)
!122 = !DILocation(line: 121, column: 2, scope: !115)
!123 = !DILocation(line: 123, column: 9, scope: !115)
!124 = !DILocation(line: 123, column: 7, scope: !115)
!125 = !DILocation(line: 124, column: 6, scope: !126)
!126 = distinct !DILexicalBlock(scope: !115, file: !10, line: 124, column: 6)
!127 = !DILocation(line: 124, column: 11, scope: !126)
!128 = !DILocation(line: 124, column: 6, scope: !115)
!129 = !DILocation(line: 130, column: 7, scope: !130)
!130 = distinct !DILexicalBlock(scope: !131, file: !10, line: 130, column: 7)
!131 = distinct !DILexicalBlock(scope: !126, file: !10, line: 124, column: 20)
!132 = !DILocation(line: 130, column: 32, scope: !130)
!133 = !DILocation(line: 130, column: 29, scope: !130)
!134 = !DILocation(line: 130, column: 37, scope: !130)
!135 = !DILocation(line: 131, column: 21, scope: !130)
!136 = !DILocation(line: 131, column: 28, scope: !130)
!137 = !DILocation(line: 131, column: 7, scope: !130)
!138 = !DILocation(line: 131, column: 40, scope: !130)
!139 = !DILocation(line: 130, column: 7, scope: !131)
!140 = !DILocation(line: 132, column: 4, scope: !141)
!141 = distinct !DILexicalBlock(scope: !130, file: !10, line: 131, column: 49)
!142 = !DILocation(line: 141, column: 3, scope: !131)
!143 = !DILocation(line: 142, column: 11, scope: !144)
!144 = distinct !DILexicalBlock(scope: !145, file: !10, line: 141, column: 12)
!145 = distinct !DILexicalBlock(scope: !146, file: !10, line: 141, column: 3)
!146 = distinct !DILexicalBlock(scope: !131, file: !10, line: 141, column: 3)
!147 = !DILocation(line: 142, column: 9, scope: !144)
!148 = !DILocation(line: 143, column: 8, scope: !149)
!149 = distinct !DILexicalBlock(scope: !144, file: !10, line: 143, column: 8)
!150 = !DILocation(line: 143, column: 13, scope: !149)
!151 = !DILocation(line: 143, column: 8, scope: !144)
!152 = !DILocation(line: 144, column: 5, scope: !149)
!153 = !DILocation(line: 146, column: 4, scope: !144)
!154 = !DILocation(line: 141, column: 3, scope: !145)
!155 = distinct !{!155, !156, !157}
!156 = !DILocation(line: 141, column: 3, scope: !146)
!157 = !DILocation(line: 147, column: 3, scope: !146)
!158 = !DILocation(line: 148, column: 2, scope: !131)
!159 = !DILocation(line: 151, column: 2, scope: !115)
!160 = !DILocation(line: 152, column: 2, scope: !115)
!161 = !DILocation(line: 153, column: 1, scope: !115)
!162 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 32, type: !163, scopeLine: 33, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !60)
!163 = !DISubroutineType(types: !164)
!164 = !{!27}
!165 = !DILocalVariable(name: "threads", scope: !162, file: !3, line: 34, type: !166)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !167, size: 128, elements: !169)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !168, line: 27, baseType: !19)
!168 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!169 = !{!170}
!170 = !DISubrange(count: 2)
!171 = !DILocation(line: 34, column: 15, scope: !162)
!172 = !DILocalVariable(name: "i", scope: !162, file: !3, line: 35, type: !27)
!173 = !DILocation(line: 35, column: 9, scope: !162)
!174 = !DILocation(line: 37, column: 32, scope: !162)
!175 = !DILocation(line: 37, column: 11, scope: !162)
!176 = !DILocation(line: 38, column: 9, scope: !177)
!177 = distinct !DILexicalBlock(scope: !162, file: !3, line: 38, column: 9)
!178 = !DILocation(line: 38, column: 15, scope: !177)
!179 = !DILocation(line: 38, column: 9, scope: !162)
!180 = !DILocation(line: 40, column: 9, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !3, line: 39, column: 5)
!182 = !DILocation(line: 43, column: 10, scope: !162)
!183 = !DILocation(line: 45, column: 12, scope: !184)
!184 = distinct !DILexicalBlock(scope: !162, file: !3, line: 45, column: 5)
!185 = !DILocation(line: 45, column: 10, scope: !184)
!186 = !DILocation(line: 45, column: 17, scope: !187)
!187 = distinct !DILexicalBlock(scope: !184, file: !3, line: 45, column: 5)
!188 = !DILocation(line: 45, column: 19, scope: !187)
!189 = !DILocation(line: 45, column: 5, scope: !184)
!190 = !DILocation(line: 47, column: 37, scope: !191)
!191 = distinct !DILexicalBlock(scope: !192, file: !3, line: 47, column: 13)
!192 = distinct !DILexicalBlock(scope: !187, file: !3, line: 46, column: 5)
!193 = !DILocation(line: 47, column: 29, scope: !191)
!194 = !DILocation(line: 47, column: 68, scope: !191)
!195 = !DILocation(line: 47, column: 60, scope: !191)
!196 = !DILocation(line: 47, column: 52, scope: !191)
!197 = !DILocation(line: 47, column: 13, scope: !191)
!198 = !DILocation(line: 47, column: 71, scope: !191)
!199 = !DILocation(line: 47, column: 13, scope: !192)
!200 = !DILocation(line: 49, column: 18, scope: !201)
!201 = distinct !DILexicalBlock(scope: !191, file: !3, line: 48, column: 9)
!202 = !DILocation(line: 49, column: 13, scope: !201)
!203 = !DILocation(line: 50, column: 13, scope: !201)
!204 = !DILocation(line: 52, column: 5, scope: !192)
!205 = !DILocation(line: 45, column: 32, scope: !187)
!206 = !DILocation(line: 45, column: 5, scope: !187)
!207 = distinct !{!207, !189, !208, !111}
!208 = !DILocation(line: 52, column: 5, scope: !184)
!209 = !DILocation(line: 54, column: 12, scope: !210)
!210 = distinct !DILexicalBlock(scope: !162, file: !3, line: 54, column: 5)
!211 = !DILocation(line: 54, column: 10, scope: !210)
!212 = !DILocation(line: 54, column: 17, scope: !213)
!213 = distinct !DILexicalBlock(scope: !210, file: !3, line: 54, column: 5)
!214 = !DILocation(line: 54, column: 19, scope: !213)
!215 = !DILocation(line: 54, column: 5, scope: !210)
!216 = !DILocation(line: 56, column: 34, scope: !217)
!217 = distinct !DILexicalBlock(scope: !218, file: !3, line: 56, column: 13)
!218 = distinct !DILexicalBlock(scope: !213, file: !3, line: 55, column: 5)
!219 = !DILocation(line: 56, column: 26, scope: !217)
!220 = !DILocation(line: 56, column: 13, scope: !217)
!221 = !DILocation(line: 56, column: 44, scope: !217)
!222 = !DILocation(line: 56, column: 13, scope: !218)
!223 = !DILocation(line: 58, column: 18, scope: !224)
!224 = distinct !DILexicalBlock(scope: !217, file: !3, line: 57, column: 9)
!225 = !DILocation(line: 58, column: 13, scope: !224)
!226 = !DILocation(line: 59, column: 13, scope: !224)
!227 = !DILocation(line: 61, column: 5, scope: !218)
!228 = !DILocation(line: 54, column: 32, scope: !213)
!229 = !DILocation(line: 54, column: 5, scope: !213)
!230 = distinct !{!230, !215, !231, !111}
!231 = !DILocation(line: 61, column: 5, scope: !210)
!232 = !DILocation(line: 63, column: 5, scope: !233)
!233 = distinct !DILexicalBlock(scope: !234, file: !3, line: 63, column: 5)
!234 = distinct !DILexicalBlock(scope: !162, file: !3, line: 63, column: 5)
!235 = !DILocation(line: 63, column: 5, scope: !234)
!236 = !DILocation(line: 65, column: 10, scope: !162)
!237 = !DILocation(line: 65, column: 5, scope: !162)
!238 = !DILocation(line: 67, column: 5, scope: !162)
!239 = distinct !DISubprogram(name: "ck_pr_fence_store_atomic", scope: !240, file: !240, line: 112, type: !241, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!240 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!241 = !DISubroutineType(types: !242)
!242 = !{null}
!243 = !DILocation(line: 112, column: 1, scope: !239)
!244 = distinct !DISubprogram(name: "ck_pr_fas_ptr", scope: !245, file: !245, line: 183, type: !246, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!245 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!246 = !DISubroutineType(types: !247)
!247 = !{!5, !5, !5}
!248 = !DILocalVariable(name: "target", arg: 1, scope: !244, file: !245, line: 183, type: !5)
!249 = !DILocation(line: 183, column: 1, scope: !244)
!250 = !DILocalVariable(name: "v", arg: 2, scope: !244, file: !245, line: 183, type: !5)
!251 = !DILocalVariable(name: "previous", scope: !244, file: !245, line: 183, type: !5)
!252 = !DILocalVariable(name: "tmp", scope: !244, file: !245, line: 183, type: !5)
!253 = !{i64 2147766235, i64 2147766348, i64 2147766419}
!254 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !255, file: !255, line: 159, type: !256, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!255 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!256 = !DISubroutineType(types: !257)
!257 = !{null, !5, !21}
!258 = !DILocalVariable(name: "target", arg: 1, scope: !254, file: !255, line: 159, type: !5)
!259 = !DILocation(line: 159, column: 1, scope: !254)
!260 = !DILocalVariable(name: "v", arg: 2, scope: !254, file: !255, line: 159, type: !21)
!261 = !{i64 2147724513}
!262 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !255, file: !255, line: 123, type: !263, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!263 = !DISubroutineType(types: !264)
!264 = !{!15, !265}
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 64)
!266 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!267 = !DILocalVariable(name: "target", arg: 1, scope: !262, file: !255, line: 123, type: !265)
!268 = !DILocation(line: 123, column: 1, scope: !262)
!269 = !DILocalVariable(name: "r", scope: !262, file: !255, line: 123, type: !8)
!270 = !{i64 2147722729}
!271 = distinct !DISubprogram(name: "ck_pr_stall", scope: !255, file: !255, line: 50, type: !241, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!272 = !DILocation(line: 53, column: 2, scope: !271)
!273 = !{i64 223951}
!274 = !DILocation(line: 54, column: 2, scope: !271)
!275 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !240, file: !240, line: 122, type: !241, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!276 = !DILocation(line: 122, column: 1, scope: !275)
!277 = distinct !DISubprogram(name: "ck_pr_fence_strict_store_atomic", scope: !255, file: !255, line: 71, type: !241, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!278 = !DILocation(line: 71, column: 1, scope: !277)
!279 = !{i64 2147717623}
!280 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !255, file: !255, line: 81, type: !241, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!281 = !DILocation(line: 81, column: 1, scope: !280)
!282 = !{i64 2147720251}
!283 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !240, file: !240, line: 123, type: !241, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!284 = !DILocation(line: 123, column: 1, scope: !283)
!285 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !255, file: !255, line: 114, type: !286, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!286 = !DISubroutineType(types: !287)
!287 = !{!5, !21}
!288 = !DILocalVariable(name: "target", arg: 1, scope: !285, file: !255, line: 114, type: !21)
!289 = !DILocation(line: 114, column: 1, scope: !285)
!290 = !DILocalVariable(name: "r", scope: !285, file: !255, line: 114, type: !8)
!291 = !{i64 2147720852}
!292 = distinct !DISubprogram(name: "ck_pr_cas_ptr", scope: !245, file: !245, line: 144, type: !293, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!293 = !DISubroutineType(types: !294)
!294 = !{!295, !5, !5, !5}
!295 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!296 = !DILocalVariable(name: "target", arg: 1, scope: !292, file: !245, line: 144, type: !5)
!297 = !DILocation(line: 144, column: 1, scope: !292)
!298 = !DILocalVariable(name: "compare", arg: 2, scope: !292, file: !245, line: 144, type: !5)
!299 = !DILocalVariable(name: "set", arg: 3, scope: !292, file: !245, line: 144, type: !5)
!300 = !DILocalVariable(name: "previous", scope: !292, file: !245, line: 144, type: !5)
!301 = !DILocalVariable(name: "tmp", scope: !292, file: !245, line: 144, type: !5)
!302 = !{i64 2147743279, i64 2147743394, i64 2147743460, i64 2147743513, i64 2147743585, i64 2147743643}
!303 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !255, file: !255, line: 168, type: !304, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!304 = !DISubroutineType(types: !305)
!305 = !{null, !23, !15}
!306 = !DILocalVariable(name: "target", arg: 1, scope: !303, file: !255, line: 168, type: !23)
!307 = !DILocation(line: 168, column: 1, scope: !303)
!308 = !DILocalVariable(name: "v", arg: 2, scope: !303, file: !255, line: 168, type: !15)
!309 = !{i64 2147726416}
!310 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !255, file: !255, line: 82, type: !241, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!311 = !DILocation(line: 82, column: 1, scope: !310)
!312 = !{i64 2147720508}
