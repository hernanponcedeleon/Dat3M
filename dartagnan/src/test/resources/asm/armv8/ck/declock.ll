; ModuleID = 'benchmarks/ck/declock.c'
source_filename = "benchmarks/ck/declock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_dec = type { i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !15
@lock = dso_local global %struct.ck_spinlock_dec zeroinitializer, align 4, !dbg !35
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/declock.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !29
@nodes = dso_local global ptr null, align 8, !dbg !42

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !53 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !57, !DIExpression(), !58)
    #dbg_declare(ptr %3, !59, !DIExpression(), !60)
  %5 = load ptr, ptr %2, align 8, !dbg !61
  %6 = ptrtoint ptr %5 to i64, !dbg !62
  store i64 %6, ptr %3, align 8, !dbg !60
  %7 = load i64, ptr %3, align 8, !dbg !63
  %8 = icmp eq i64 %7, 1, !dbg !65
  br i1 %8, label %9, label %15, !dbg !66

9:                                                ; preds = %1
    #dbg_declare(ptr %4, !67, !DIExpression(), !70)
  %10 = call i1 @ck_spinlock_dec_trylock(ptr noundef @lock), !dbg !71
  %11 = zext i1 %10 to i8, !dbg !70
  store i8 %11, ptr %4, align 1, !dbg !70
  %12 = load i8, ptr %4, align 1, !dbg !72
  %13 = trunc i8 %12 to i1, !dbg !72
  %14 = zext i1 %13 to i32, !dbg !72
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !73
  br label %16, !dbg !74

15:                                               ; preds = %1
  call void @ck_spinlock_dec_lock(ptr noundef @lock), !dbg !75
  br label %16

16:                                               ; preds = %15, %9
  %17 = load i32, ptr @x, align 4, !dbg !77
  %18 = add nsw i32 %17, 1, !dbg !77
  store i32 %18, ptr @x, align 4, !dbg !77
  %19 = load i32, ptr @y, align 4, !dbg !78
  %20 = add nsw i32 %19, 1, !dbg !78
  store i32 %20, ptr @y, align 4, !dbg !78
  call void @ck_spinlock_dec_unlock(ptr noundef @lock), !dbg !79
  ret ptr null, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_spinlock_dec_trylock(ptr noundef %0) #0 !dbg !81 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !85, !DIExpression(), !86)
    #dbg_declare(ptr %3, !87, !DIExpression(), !88)
  %4 = load ptr, ptr %2, align 8, !dbg !89
  %5 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %4, i32 0, i32 0, !dbg !90
  %6 = call i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef 0), !dbg !91
  store i32 %6, ptr %3, align 4, !dbg !92
  call void @ck_pr_fence_lock(), !dbg !93
  %7 = load i32, ptr %3, align 4, !dbg !94
  %8 = icmp eq i32 %7, 1, !dbg !95
  ret i1 %8, !dbg !96
}

declare void @__VERIFIER_assume(i32 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_dec_lock(ptr noundef %0) #0 !dbg !97 {
  %2 = alloca ptr, align 8
  %3 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !100, !DIExpression(), !101)
    #dbg_declare(ptr %3, !102, !DIExpression(), !103)
  br label %4, !dbg !104

4:                                                ; preds = %19, %1
  %5 = load ptr, ptr %2, align 8, !dbg !105
  %6 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %5, i32 0, i32 0, !dbg !109
  call void @ck_pr_dec_uint_zero(ptr noundef %6, ptr noundef %3), !dbg !110
  %7 = load i8, ptr %3, align 1, !dbg !111
  %8 = trunc i8 %7 to i1, !dbg !111
  %9 = zext i1 %8 to i32, !dbg !111
  %10 = icmp eq i32 %9, 1, !dbg !113
  br i1 %10, label %11, label %12, !dbg !114

11:                                               ; preds = %4
  br label %20, !dbg !115

12:                                               ; preds = %4
  br label %13, !dbg !116

13:                                               ; preds = %18, %12
  %14 = load ptr, ptr %2, align 8, !dbg !117
  %15 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %14, i32 0, i32 0, !dbg !117
  %16 = call i32 @ck_pr_md_load_uint(ptr noundef %15), !dbg !117
  %17 = icmp ne i32 %16, 1, !dbg !118
  br i1 %17, label %18, label %19, !dbg !116

18:                                               ; preds = %13
  call void @ck_pr_stall(), !dbg !119
  br label %13, !dbg !116, !llvm.loop !120

19:                                               ; preds = %13
  br label %4, !dbg !123, !llvm.loop !124

20:                                               ; preds = %11
  call void @ck_pr_fence_lock(), !dbg !127
  ret void, !dbg !128
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_dec_unlock(ptr noundef %0) #0 !dbg !129 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !130, !DIExpression(), !131)
  call void @ck_pr_fence_unlock(), !dbg !132
  %3 = load ptr, ptr %2, align 8, !dbg !133
  %4 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %3, i32 0, i32 0, !dbg !133
  call void @ck_pr_md_store_uint(ptr noundef %4, i32 noundef 1), !dbg !133
  ret void, !dbg !134
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !135 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !138, !DIExpression(), !144)
    #dbg_declare(ptr %3, !145, !DIExpression(), !146)
  call void @ck_spinlock_dec_init(ptr noundef @lock), !dbg !147
  store i32 0, ptr %3, align 4, !dbg !148
  br label %4, !dbg !150

4:                                                ; preds = %18, %0
  %5 = load i32, ptr %3, align 4, !dbg !151
  %6 = icmp slt i32 %5, 2, !dbg !153
  br i1 %6, label %7, label %21, !dbg !154

7:                                                ; preds = %4
  %8 = load i32, ptr %3, align 4, !dbg !155
  %9 = sext i32 %8 to i64, !dbg !158
  %10 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %9, !dbg !158
  %11 = load i32, ptr %3, align 4, !dbg !159
  %12 = sext i32 %11 to i64, !dbg !160
  %13 = inttoptr i64 %12 to ptr, !dbg !161
  %14 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %13) #5, !dbg !162
  %15 = icmp ne i32 %14, 0, !dbg !163
  br i1 %15, label %16, label %17, !dbg !164

16:                                               ; preds = %7
  call void @exit(i32 noundef 1) #6, !dbg !165
  unreachable, !dbg !165

17:                                               ; preds = %7
  br label %18, !dbg !167

18:                                               ; preds = %17
  %19 = load i32, ptr %3, align 4, !dbg !168
  %20 = add nsw i32 %19, 1, !dbg !168
  store i32 %20, ptr %3, align 4, !dbg !168
  br label %4, !dbg !169, !llvm.loop !170

21:                                               ; preds = %4
  store i32 0, ptr %3, align 4, !dbg !172
  br label %22, !dbg !174

22:                                               ; preds = %34, %21
  %23 = load i32, ptr %3, align 4, !dbg !175
  %24 = icmp slt i32 %23, 2, !dbg !177
  br i1 %24, label %25, label %37, !dbg !178

25:                                               ; preds = %22
  %26 = load i32, ptr %3, align 4, !dbg !179
  %27 = sext i32 %26 to i64, !dbg !182
  %28 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %27, !dbg !182
  %29 = load i64, ptr %28, align 8, !dbg !182
  %30 = call i32 @pthread_join(i64 noundef %29, ptr noundef null), !dbg !183
  %31 = icmp ne i32 %30, 0, !dbg !184
  br i1 %31, label %32, label %33, !dbg !185

32:                                               ; preds = %25
  call void @exit(i32 noundef 1) #6, !dbg !186
  unreachable, !dbg !186

33:                                               ; preds = %25
  br label %34, !dbg !188

34:                                               ; preds = %33
  %35 = load i32, ptr %3, align 4, !dbg !189
  %36 = add nsw i32 %35, 1, !dbg !189
  store i32 %36, ptr %3, align 4, !dbg !189
  br label %22, !dbg !190, !llvm.loop !191

37:                                               ; preds = %22
  %38 = load i32, ptr @x, align 4, !dbg !193
  %39 = icmp eq i32 %38, 2, !dbg !193
  br i1 %39, label %40, label %44, !dbg !193

40:                                               ; preds = %37
  %41 = load i32, ptr @y, align 4, !dbg !193
  %42 = icmp eq i32 %41, 2, !dbg !193
  br i1 %42, label %43, label %44, !dbg !196

43:                                               ; preds = %40
  br label %45, !dbg !196

44:                                               ; preds = %40, %37
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 59, ptr noundef @__PRETTY_FUNCTION__.main) #7, !dbg !193
  unreachable, !dbg !193

45:                                               ; preds = %43
  ret i32 0, !dbg !197
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_dec_init(ptr noundef %0) #0 !dbg !198 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !199, !DIExpression(), !200)
  %3 = load ptr, ptr %2, align 8, !dbg !201
  %4 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %3, i32 0, i32 0, !dbg !202
  store i32 1, ptr %4, align 4, !dbg !203
  call void @ck_pr_barrier(), !dbg !204
  ret void, !dbg !205
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #1

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_fas_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !206 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !210, !DIExpression(), !211)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !212, !DIExpression(), !211)
    #dbg_declare(ptr %5, !213, !DIExpression(), !211)
    #dbg_declare(ptr %6, !214, !DIExpression(), !211)
  %7 = load ptr, ptr %3, align 8, !dbg !211
  %8 = load i32, ptr %4, align 4, !dbg !211
  %9 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #5, !dbg !211, !srcloc !215
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !211
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !211
  store i32 %10, ptr %5, align 4, !dbg !211
  store i32 %11, ptr %6, align 4, !dbg !211
  %12 = load i32, ptr %5, align 4, !dbg !211
  ret i32 %12, !dbg !211
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !216 {
  call void @ck_pr_fence_strict_lock(), !dbg !220
  ret void, !dbg !220
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !221 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !223, !srcloc !224
  ret void, !dbg !223
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_dec_uint_zero(ptr noundef %0, ptr noundef %1) #0 !dbg !225 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !229, !DIExpression(), !230)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !231, !DIExpression(), !230)
  %5 = load ptr, ptr %3, align 8, !dbg !230
  %6 = call i1 @ck_pr_dec_uint_is_zero(ptr noundef %5), !dbg !230
  %7 = load ptr, ptr %4, align 8, !dbg !230
  %8 = zext i1 %6 to i8, !dbg !230
  store i8 %8, ptr %7, align 1, !dbg !230
  ret void, !dbg !230
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !232 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !237, !DIExpression(), !238)
    #dbg_declare(ptr %3, !239, !DIExpression(), !238)
  store i64 0, ptr %3, align 8, !dbg !238
  %4 = load ptr, ptr %2, align 8, !dbg !238
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #5, !dbg !238, !srcloc !240
  store i64 %5, ptr %3, align 8, !dbg !238
  %6 = load i64, ptr %3, align 8, !dbg !238
  %7 = trunc i64 %6 to i32, !dbg !238
  ret i32 %7, !dbg !238
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !241 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !242, !srcloc !243
  ret void, !dbg !244
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_dec_uint_is_zero(ptr noundef %0) #0 !dbg !245 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
    #dbg_declare(ptr %3, !250, !DIExpression(), !249)
    #dbg_declare(ptr %4, !251, !DIExpression(), !249)
  %5 = load ptr, ptr %2, align 8, !dbg !249
  %6 = call i32 @ck_pr_md_load_uint(ptr noundef %5), !dbg !249
  store i32 %6, ptr %4, align 4, !dbg !249
  %7 = load i32, ptr %4, align 4, !dbg !249
  store i32 %7, ptr %3, align 4, !dbg !249
  br label %8, !dbg !249

8:                                                ; preds = %16, %1
  %9 = load ptr, ptr %2, align 8, !dbg !249
  %10 = load i32, ptr %3, align 4, !dbg !249
  %11 = load i32, ptr %3, align 4, !dbg !249
  %12 = sub i32 %11, 1, !dbg !249
  %13 = call i1 @ck_pr_cas_uint_value(ptr noundef %9, i32 noundef %10, i32 noundef %12, ptr noundef %3), !dbg !249
  %14 = zext i1 %13 to i32, !dbg !249
  %15 = icmp eq i32 %14, 0, !dbg !249
  br i1 %15, label %16, label %17, !dbg !249

16:                                               ; preds = %8
  call void @ck_pr_stall(), !dbg !249
  br label %8, !dbg !249, !llvm.loop !252

17:                                               ; preds = %8
  %18 = load i32, ptr %3, align 4, !dbg !249
  %19 = icmp eq i32 %18, 1, !dbg !249
  ret i1 %19, !dbg !249
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_uint_value(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) #0 !dbg !253 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !256, !DIExpression(), !257)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !258, !DIExpression(), !257)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !259, !DIExpression(), !257)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !260, !DIExpression(), !257)
    #dbg_declare(ptr %9, !261, !DIExpression(), !257)
    #dbg_declare(ptr %10, !262, !DIExpression(), !257)
  %11 = load ptr, ptr %5, align 8, !dbg !257
  %12 = load i32, ptr %7, align 4, !dbg !257
  %13 = load i32, ptr %6, align 4, !dbg !257
  %14 = call { i32, i32 } asm sideeffect "1:\0Aldxr ${0:w}, [$2]\0Acmp  ${0:w}, ${4:w}\0Ab.ne 2f\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %11, i32 %12, i32 %13) #5, !dbg !257, !srcloc !263
  %15 = extractvalue { i32, i32 } %14, 0, !dbg !257
  %16 = extractvalue { i32, i32 } %14, 1, !dbg !257
  store i32 %15, ptr %9, align 4, !dbg !257
  store i32 %16, ptr %10, align 4, !dbg !257
  %17 = load i32, ptr %9, align 4, !dbg !257
  %18 = load ptr, ptr %8, align 8, !dbg !257
  store i32 %17, ptr %18, align 4, !dbg !257
  %19 = load i32, ptr %9, align 4, !dbg !257
  %20 = load i32, ptr %6, align 4, !dbg !257
  %21 = icmp eq i32 %19, %20, !dbg !257
  ret i1 %21, !dbg !257
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !264 {
  call void @ck_pr_fence_strict_unlock(), !dbg !265
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !266 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !269, !DIExpression(), !270)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !271, !DIExpression(), !270)
  %5 = load ptr, ptr %3, align 8, !dbg !270
  %6 = load ptr, ptr %3, align 8, !dbg !270
  %7 = load i32, ptr %4, align 4, !dbg !270
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #5, !dbg !270, !srcloc !272
  ret void, !dbg !270
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !273 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !274, !srcloc !275
  ret void, !dbg !274
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !276 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !278, !srcloc !279
  ret void, !dbg !280
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { nounwind }
attributes #6 = { noreturn nounwind }
attributes #7 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!45, !46, !47, !48, !49, !50, !51}
!llvm.ident = !{!52}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 12, type: !17, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/declock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "30fa24ff6bfc9964c8665f42f6017fd2")
!4 = !{!5, !8, !9, !12, !13}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 76, baseType: !7)
!6 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!7 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!11 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!14 = !{!0, !15, !18, !24, !29, !35, !42}
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 12, type: !17, isLocal: false, isDefinition: true)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 248, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 31)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 192, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 24)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 88, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 11)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 13, type: !37, isLocal: false, isDefinition: true)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_dec_t", file: !38, line: 46, baseType: !39)
!38 = !DIFile(filename: "ck/include/spinlock/dec.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ebf75fdec979dfc7f06fb0ef6eee88f9")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_dec", file: !38, line: 43, size: 32, elements: !40)
!40 = !{!41}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !39, file: !38, line: 44, baseType: !12, size: 32)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 14, type: !44, isLocal: false, isDefinition: true)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!45 = !{i32 7, !"Dwarf Version", i32 5}
!46 = !{i32 2, !"Debug Info Version", i32 3}
!47 = !{i32 1, !"wchar_size", i32 4}
!48 = !{i32 8, !"PIC Level", i32 2}
!49 = !{i32 7, !"PIE Level", i32 2}
!50 = !{i32 7, !"uwtable", i32 2}
!51 = !{i32 7, !"frame-pointer", i32 1}
!52 = !{!"Debian clang version 19.1.7 (3+b1)"}
!53 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 16, type: !54, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !56)
!54 = !DISubroutineType(types: !55)
!55 = !{!8, !8}
!56 = !{}
!57 = !DILocalVariable(name: "arg", arg: 1, scope: !53, file: !3, line: 16, type: !8)
!58 = !DILocation(line: 16, column: 17, scope: !53)
!59 = !DILocalVariable(name: "tid", scope: !53, file: !3, line: 18, type: !5)
!60 = !DILocation(line: 18, column: 14, scope: !53)
!61 = !DILocation(line: 18, column: 31, scope: !53)
!62 = !DILocation(line: 18, column: 21, scope: !53)
!63 = !DILocation(line: 20, column: 9, scope: !64)
!64 = distinct !DILexicalBlock(scope: !53, file: !3, line: 20, column: 9)
!65 = !DILocation(line: 20, column: 13, scope: !64)
!66 = !DILocation(line: 20, column: 9, scope: !53)
!67 = !DILocalVariable(name: "acquired", scope: !68, file: !3, line: 22, type: !69)
!68 = distinct !DILexicalBlock(scope: !64, file: !3, line: 21, column: 5)
!69 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!70 = !DILocation(line: 22, column: 14, scope: !68)
!71 = !DILocation(line: 22, column: 25, scope: !68)
!72 = !DILocation(line: 23, column: 27, scope: !68)
!73 = !DILocation(line: 23, column: 9, scope: !68)
!74 = !DILocation(line: 24, column: 5, scope: !68)
!75 = !DILocation(line: 27, column: 9, scope: !76)
!76 = distinct !DILexicalBlock(scope: !64, file: !3, line: 26, column: 5)
!77 = !DILocation(line: 29, column: 6, scope: !53)
!78 = !DILocation(line: 30, column: 6, scope: !53)
!79 = !DILocation(line: 31, column: 5, scope: !53)
!80 = !DILocation(line: 33, column: 5, scope: !53)
!81 = distinct !DISubprogram(name: "ck_spinlock_dec_trylock", scope: !38, file: !38, line: 60, type: !82, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!82 = !DISubroutineType(types: !83)
!83 = !{!69, !84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!85 = !DILocalVariable(name: "lock", arg: 1, scope: !81, file: !38, line: 60, type: !84)
!86 = !DILocation(line: 60, column: 49, scope: !81)
!87 = !DILocalVariable(name: "value", scope: !81, file: !38, line: 62, type: !12)
!88 = !DILocation(line: 62, column: 15, scope: !81)
!89 = !DILocation(line: 64, column: 26, scope: !81)
!90 = !DILocation(line: 64, column: 32, scope: !81)
!91 = !DILocation(line: 64, column: 10, scope: !81)
!92 = !DILocation(line: 64, column: 8, scope: !81)
!93 = !DILocation(line: 65, column: 2, scope: !81)
!94 = !DILocation(line: 66, column: 9, scope: !81)
!95 = !DILocation(line: 66, column: 15, scope: !81)
!96 = !DILocation(line: 66, column: 2, scope: !81)
!97 = distinct !DISubprogram(name: "ck_spinlock_dec_lock", scope: !38, file: !38, line: 80, type: !98, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!98 = !DISubroutineType(types: !99)
!99 = !{null, !84}
!100 = !DILocalVariable(name: "lock", arg: 1, scope: !97, file: !38, line: 80, type: !84)
!101 = !DILocation(line: 80, column: 46, scope: !97)
!102 = !DILocalVariable(name: "r", scope: !97, file: !38, line: 82, type: !69)
!103 = !DILocation(line: 82, column: 7, scope: !97)
!104 = !DILocation(line: 84, column: 2, scope: !97)
!105 = !DILocation(line: 90, column: 24, scope: !106)
!106 = distinct !DILexicalBlock(scope: !107, file: !38, line: 84, column: 11)
!107 = distinct !DILexicalBlock(scope: !108, file: !38, line: 84, column: 2)
!108 = distinct !DILexicalBlock(scope: !97, file: !38, line: 84, column: 2)
!109 = !DILocation(line: 90, column: 30, scope: !106)
!110 = !DILocation(line: 90, column: 3, scope: !106)
!111 = !DILocation(line: 91, column: 7, scope: !112)
!112 = distinct !DILexicalBlock(scope: !106, file: !38, line: 91, column: 7)
!113 = !DILocation(line: 91, column: 9, scope: !112)
!114 = !DILocation(line: 91, column: 7, scope: !106)
!115 = !DILocation(line: 92, column: 4, scope: !112)
!116 = !DILocation(line: 95, column: 3, scope: !106)
!117 = !DILocation(line: 95, column: 10, scope: !106)
!118 = !DILocation(line: 95, column: 40, scope: !106)
!119 = !DILocation(line: 96, column: 4, scope: !106)
!120 = distinct !{!120, !116, !121, !122}
!121 = !DILocation(line: 96, column: 16, scope: !106)
!122 = !{!"llvm.loop.mustprogress"}
!123 = !DILocation(line: 84, column: 2, scope: !107)
!124 = distinct !{!124, !125, !126}
!125 = !DILocation(line: 84, column: 2, scope: !108)
!126 = !DILocation(line: 97, column: 2, scope: !108)
!127 = !DILocation(line: 99, column: 2, scope: !97)
!128 = !DILocation(line: 100, column: 2, scope: !97)
!129 = distinct !DISubprogram(name: "ck_spinlock_dec_unlock", scope: !38, file: !38, line: 123, type: !98, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!130 = !DILocalVariable(name: "lock", arg: 1, scope: !129, file: !38, line: 123, type: !84)
!131 = !DILocation(line: 123, column: 48, scope: !129)
!132 = !DILocation(line: 126, column: 2, scope: !129)
!133 = !DILocation(line: 132, column: 2, scope: !129)
!134 = !DILocation(line: 133, column: 2, scope: !129)
!135 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 36, type: !136, scopeLine: 37, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !56)
!136 = !DISubroutineType(types: !137)
!137 = !{!17}
!138 = !DILocalVariable(name: "threads", scope: !135, file: !3, line: 38, type: !139)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !140, size: 128, elements: !142)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !141, line: 27, baseType: !11)
!141 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!142 = !{!143}
!143 = !DISubrange(count: 2)
!144 = !DILocation(line: 38, column: 15, scope: !135)
!145 = !DILocalVariable(name: "i", scope: !135, file: !3, line: 39, type: !17)
!146 = !DILocation(line: 39, column: 9, scope: !135)
!147 = !DILocation(line: 41, column: 5, scope: !135)
!148 = !DILocation(line: 43, column: 12, scope: !149)
!149 = distinct !DILexicalBlock(scope: !135, file: !3, line: 43, column: 5)
!150 = !DILocation(line: 43, column: 10, scope: !149)
!151 = !DILocation(line: 43, column: 17, scope: !152)
!152 = distinct !DILexicalBlock(scope: !149, file: !3, line: 43, column: 5)
!153 = !DILocation(line: 43, column: 19, scope: !152)
!154 = !DILocation(line: 43, column: 5, scope: !149)
!155 = !DILocation(line: 45, column: 37, scope: !156)
!156 = distinct !DILexicalBlock(scope: !157, file: !3, line: 45, column: 13)
!157 = distinct !DILexicalBlock(scope: !152, file: !3, line: 44, column: 5)
!158 = !DILocation(line: 45, column: 29, scope: !156)
!159 = !DILocation(line: 45, column: 68, scope: !156)
!160 = !DILocation(line: 45, column: 60, scope: !156)
!161 = !DILocation(line: 45, column: 52, scope: !156)
!162 = !DILocation(line: 45, column: 13, scope: !156)
!163 = !DILocation(line: 45, column: 71, scope: !156)
!164 = !DILocation(line: 45, column: 13, scope: !157)
!165 = !DILocation(line: 47, column: 13, scope: !166)
!166 = distinct !DILexicalBlock(scope: !156, file: !3, line: 46, column: 9)
!167 = !DILocation(line: 49, column: 5, scope: !157)
!168 = !DILocation(line: 43, column: 32, scope: !152)
!169 = !DILocation(line: 43, column: 5, scope: !152)
!170 = distinct !{!170, !154, !171, !122}
!171 = !DILocation(line: 49, column: 5, scope: !149)
!172 = !DILocation(line: 51, column: 12, scope: !173)
!173 = distinct !DILexicalBlock(scope: !135, file: !3, line: 51, column: 5)
!174 = !DILocation(line: 51, column: 10, scope: !173)
!175 = !DILocation(line: 51, column: 17, scope: !176)
!176 = distinct !DILexicalBlock(scope: !173, file: !3, line: 51, column: 5)
!177 = !DILocation(line: 51, column: 19, scope: !176)
!178 = !DILocation(line: 51, column: 5, scope: !173)
!179 = !DILocation(line: 53, column: 34, scope: !180)
!180 = distinct !DILexicalBlock(scope: !181, file: !3, line: 53, column: 13)
!181 = distinct !DILexicalBlock(scope: !176, file: !3, line: 52, column: 5)
!182 = !DILocation(line: 53, column: 26, scope: !180)
!183 = !DILocation(line: 53, column: 13, scope: !180)
!184 = !DILocation(line: 53, column: 44, scope: !180)
!185 = !DILocation(line: 53, column: 13, scope: !181)
!186 = !DILocation(line: 55, column: 13, scope: !187)
!187 = distinct !DILexicalBlock(scope: !180, file: !3, line: 54, column: 9)
!188 = !DILocation(line: 57, column: 5, scope: !181)
!189 = !DILocation(line: 51, column: 32, scope: !176)
!190 = !DILocation(line: 51, column: 5, scope: !176)
!191 = distinct !{!191, !178, !192, !122}
!192 = !DILocation(line: 57, column: 5, scope: !173)
!193 = !DILocation(line: 59, column: 5, scope: !194)
!194 = distinct !DILexicalBlock(scope: !195, file: !3, line: 59, column: 5)
!195 = distinct !DILexicalBlock(scope: !135, file: !3, line: 59, column: 5)
!196 = !DILocation(line: 59, column: 5, scope: !195)
!197 = !DILocation(line: 61, column: 5, scope: !135)
!198 = distinct !DISubprogram(name: "ck_spinlock_dec_init", scope: !38, file: !38, line: 51, type: !98, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!199 = !DILocalVariable(name: "lock", arg: 1, scope: !198, file: !38, line: 51, type: !84)
!200 = !DILocation(line: 51, column: 46, scope: !198)
!201 = !DILocation(line: 54, column: 2, scope: !198)
!202 = !DILocation(line: 54, column: 8, scope: !198)
!203 = !DILocation(line: 54, column: 14, scope: !198)
!204 = !DILocation(line: 55, column: 2, scope: !198)
!205 = !DILocation(line: 56, column: 2, scope: !198)
!206 = distinct !DISubprogram(name: "ck_pr_fas_uint", scope: !207, file: !207, line: 185, type: !208, scopeLine: 185, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!207 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!208 = !DISubroutineType(types: !209)
!209 = !{!12, !13, !12}
!210 = !DILocalVariable(name: "target", arg: 1, scope: !206, file: !207, line: 185, type: !13)
!211 = !DILocation(line: 185, column: 1, scope: !206)
!212 = !DILocalVariable(name: "v", arg: 2, scope: !206, file: !207, line: 185, type: !12)
!213 = !DILocalVariable(name: "previous", scope: !206, file: !207, line: 185, type: !12)
!214 = !DILocalVariable(name: "tmp", scope: !206, file: !207, line: 185, type: !12)
!215 = !{i64 2147767822, i64 2147767935, i64 2147768006}
!216 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !217, file: !217, line: 122, type: !218, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!217 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!218 = !DISubroutineType(types: !219)
!219 = !{null}
!220 = !DILocation(line: 122, column: 1, scope: !216)
!221 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !222, file: !222, line: 81, type: !218, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!222 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!223 = !DILocation(line: 81, column: 1, scope: !221)
!224 = !{i64 2147720171}
!225 = distinct !DISubprogram(name: "ck_pr_dec_uint_zero", scope: !217, file: !217, line: 753, type: !226, scopeLine: 753, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!226 = !DISubroutineType(types: !227)
!227 = !{null, !13, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!229 = !DILocalVariable(name: "target", arg: 1, scope: !225, file: !217, line: 753, type: !13)
!230 = !DILocation(line: 753, column: 1, scope: !225)
!231 = !DILocalVariable(name: "zero", arg: 2, scope: !225, file: !217, line: 753, type: !228)
!232 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !222, file: !222, line: 123, type: !233, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!233 = !DISubroutineType(types: !234)
!234 = !{!12, !235}
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !236, size: 64)
!236 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!237 = !DILocalVariable(name: "target", arg: 1, scope: !232, file: !222, line: 123, type: !235)
!238 = !DILocation(line: 123, column: 1, scope: !232)
!239 = !DILocalVariable(name: "r", scope: !232, file: !222, line: 123, type: !7)
!240 = !{i64 2147722649}
!241 = distinct !DISubprogram(name: "ck_pr_stall", scope: !222, file: !222, line: 50, type: !218, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!242 = !DILocation(line: 53, column: 2, scope: !241)
!243 = !{i64 223871}
!244 = !DILocation(line: 54, column: 2, scope: !241)
!245 = distinct !DISubprogram(name: "ck_pr_dec_uint_is_zero", scope: !217, file: !217, line: 753, type: !246, scopeLine: 753, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!246 = !DISubroutineType(types: !247)
!247 = !{!69, !13}
!248 = !DILocalVariable(name: "target", arg: 1, scope: !245, file: !217, line: 753, type: !13)
!249 = !DILocation(line: 753, column: 1, scope: !245)
!250 = !DILocalVariable(name: "previous", scope: !245, file: !217, line: 753, type: !12)
!251 = !DILocalVariable(name: "punt", scope: !245, file: !217, line: 753, type: !12)
!252 = distinct !{!252, !249, !249, !122}
!253 = distinct !DISubprogram(name: "ck_pr_cas_uint_value", scope: !207, file: !207, line: 152, type: !254, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!254 = !DISubroutineType(types: !255)
!255 = !{!69, !13, !12, !12, !13}
!256 = !DILocalVariable(name: "target", arg: 1, scope: !253, file: !207, line: 152, type: !13)
!257 = !DILocation(line: 152, column: 1, scope: !253)
!258 = !DILocalVariable(name: "compare", arg: 2, scope: !253, file: !207, line: 152, type: !12)
!259 = !DILocalVariable(name: "set", arg: 3, scope: !253, file: !207, line: 152, type: !12)
!260 = !DILocalVariable(name: "value", arg: 4, scope: !253, file: !207, line: 152, type: !13)
!261 = !DILocalVariable(name: "previous", scope: !253, file: !207, line: 152, type: !12)
!262 = !DILocalVariable(name: "tmp", scope: !253, file: !207, line: 152, type: !12)
!263 = !{i64 2147751135, i64 2147751185, i64 2147751252, i64 2147751318, i64 2147751371, i64 2147751443, i64 2147751501}
!264 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !217, file: !217, line: 123, type: !218, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!265 = !DILocation(line: 123, column: 1, scope: !264)
!266 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !222, file: !222, line: 168, type: !267, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !56)
!267 = !DISubroutineType(types: !268)
!268 = !{null, !13, !12}
!269 = !DILocalVariable(name: "target", arg: 1, scope: !266, file: !222, line: 168, type: !13)
!270 = !DILocation(line: 168, column: 1, scope: !266)
!271 = !DILocalVariable(name: "v", arg: 2, scope: !266, file: !222, line: 168, type: !12)
!272 = !{i64 2147726336}
!273 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !222, file: !222, line: 82, type: !218, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!274 = !DILocation(line: 82, column: 1, scope: !273)
!275 = !{i64 2147720428}
!276 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !277, file: !277, line: 37, type: !218, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!277 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!278 = !DILocation(line: 40, column: 2, scope: !276)
!279 = !{i64 377597}
!280 = !DILocation(line: 41, column: 2, scope: !276)
