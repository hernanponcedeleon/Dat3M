; ModuleID = '/opt/libvsync/test/spinlock/caslock.c'
source_filename = "/opt/libvsync/test/spinlock/caslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.caslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !12
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !28
@lock = dso_local global %struct.caslock_s zeroinitializer, align 4, !dbg !33

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !62 {
  ret void, !dbg !65
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !66 {
  ret void, !dbg !67
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !68 {
  ret void, !dbg !69
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !70 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !71
  %2 = add i32 %1, 1, !dbg !71
  store i32 %2, ptr @g_cs_x, align 4, !dbg !71
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !72
  %4 = add i32 %3, 1, !dbg !72
  store i32 %4, ptr @g_cs_y, align 4, !dbg !72
  ret void, !dbg !73
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !74 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !75
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !75
  %3 = icmp eq i32 %1, %2, !dbg !75
  br i1 %3, label %4, label %5, !dbg !78

4:                                                ; preds = %0
  br label %6, !dbg !78

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !75
  unreachable, !dbg !75

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !79
  %8 = icmp eq i32 %7, 4, !dbg !79
  br i1 %8, label %9, label %10, !dbg !82

9:                                                ; preds = %6
  br label %11, !dbg !82

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !79
  unreachable, !dbg !79

11:                                               ; preds = %9
  ret void, !dbg !83
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !84 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !89, !DIExpression(), !95)
  call void @init(), !dbg !96
    #dbg_declare(ptr %3, !97, !DIExpression(), !99)
  store i64 0, ptr %3, align 8, !dbg !99
  br label %5, !dbg !100

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !101
  %7 = icmp ult i64 %6, 3, !dbg !103
  br i1 %7, label %8, label %17, !dbg !104

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !105
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !107
  %11 = load i64, ptr %3, align 8, !dbg !108
  %12 = inttoptr i64 %11 to ptr, !dbg !109
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !110
  br label %14, !dbg !111

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !112
  %16 = add i64 %15, 1, !dbg !112
  store i64 %16, ptr %3, align 8, !dbg !112
  br label %5, !dbg !113, !llvm.loop !114

17:                                               ; preds = %5
  call void @post(), !dbg !117
    #dbg_declare(ptr %4, !118, !DIExpression(), !120)
  store i64 0, ptr %4, align 8, !dbg !120
  br label %18, !dbg !121

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !122
  %20 = icmp ult i64 %19, 3, !dbg !124
  br i1 %20, label %21, label %29, !dbg !125

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !126
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !128
  %24 = load i64, ptr %23, align 8, !dbg !128
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !129
  br label %26, !dbg !130

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !131
  %28 = add i64 %27, 1, !dbg !131
  store i64 %28, ptr %4, align 8, !dbg !131
  br label %18, !dbg !132, !llvm.loop !133

29:                                               ; preds = %18
  call void @check(), !dbg !135
  call void @fini(), !dbg !136
  ret i32 0, !dbg !137
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !138 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !141, !DIExpression(), !142)
    #dbg_declare(ptr %3, !143, !DIExpression(), !144)
  %7 = load ptr, ptr %2, align 8, !dbg !145
  %8 = ptrtoint ptr %7 to i64, !dbg !146
  %9 = trunc i64 %8 to i32, !dbg !146
  store i32 %9, ptr %3, align 4, !dbg !144
    #dbg_declare(ptr %4, !147, !DIExpression(), !149)
  store i32 0, ptr %4, align 4, !dbg !149
  br label %10, !dbg !150

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !151
  %12 = icmp eq i32 %11, 0, !dbg !153
  br i1 %12, label %22, label %13, !dbg !154

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !155
  %15 = icmp eq i32 %14, 1, !dbg !155
  br i1 %15, label %16, label %20, !dbg !155

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !155
  %18 = add i32 %17, 1, !dbg !155
  %19 = icmp ult i32 %18, 2, !dbg !155
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !156
  br label %22, !dbg !154

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !157

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !158, !DIExpression(), !161)
  store i32 0, ptr %5, align 4, !dbg !161
  br label %25, !dbg !162

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !163
  %27 = icmp eq i32 %26, 0, !dbg !165
  br i1 %27, label %37, label %28, !dbg !166

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !167
  %30 = icmp eq i32 %29, 1, !dbg !167
  br i1 %30, label %31, label %35, !dbg !167

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !167
  %33 = add i32 %32, 1, !dbg !167
  %34 = icmp ult i32 %33, 1, !dbg !167
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !168
  br label %37, !dbg !166

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !169

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !170
  call void @acquire(i32 noundef %40), !dbg !172
  call void @cs(), !dbg !173
  br label %41, !dbg !174

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !175
  %43 = add nsw i32 %42, 1, !dbg !175
  store i32 %43, ptr %5, align 4, !dbg !175
  br label %25, !dbg !176, !llvm.loop !177

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !179, !DIExpression(), !181)
  store i32 0, ptr %6, align 4, !dbg !181
  br label %45, !dbg !182

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !183
  %47 = icmp eq i32 %46, 0, !dbg !185
  br i1 %47, label %57, label %48, !dbg !186

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !187
  %50 = icmp eq i32 %49, 1, !dbg !187
  br i1 %50, label %51, label %55, !dbg !187

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !187
  %53 = add i32 %52, 1, !dbg !187
  %54 = icmp ult i32 %53, 1, !dbg !187
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !188
  br label %57, !dbg !186

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !189

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !190
  call void @release(i32 noundef %60), !dbg !192
  br label %61, !dbg !193

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !194
  %63 = add nsw i32 %62, 1, !dbg !194
  store i32 %63, ptr %6, align 4, !dbg !194
  br label %45, !dbg !195, !llvm.loop !196

64:                                               ; preds = %57
  br label %65, !dbg !198

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !199
  %67 = add nsw i32 %66, 1, !dbg !199
  store i32 %67, ptr %4, align 4, !dbg !199
  br label %10, !dbg !200, !llvm.loop !201

68:                                               ; preds = %22
  ret ptr null, !dbg !203
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !204 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
  %4 = load i32, ptr %2, align 4, !dbg !209
  %5 = icmp eq i32 %4, 2, !dbg !211
  br i1 %5, label %6, label %11, !dbg !212

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !213, !DIExpression(), !217)
  %7 = call i1 @caslock_tryacquire(ptr noundef @lock), !dbg !218
  %8 = zext i1 %7 to i8, !dbg !217
  store i8 %8, ptr %3, align 1, !dbg !217
  %9 = load i8, ptr %3, align 1, !dbg !219
  %10 = trunc i8 %9 to i1, !dbg !219
  call void @verification_assume(i1 noundef %10), !dbg !220
  br label %12, !dbg !221

11:                                               ; preds = %1
  call void @caslock_acquire(ptr noundef @lock), !dbg !222
  br label %12

12:                                               ; preds = %11, %6
  ret void, !dbg !224
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @caslock_tryacquire(ptr noundef %0) #0 !dbg !225 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !229, !DIExpression(), !230)
  %3 = load ptr, ptr %2, align 8, !dbg !231
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !232
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !233
  %6 = icmp eq i32 %5, 0, !dbg !234
  ret i1 %6, !dbg !235
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_assume(i1 noundef %0) #0 !dbg !236 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !240, !DIExpression(), !241)
  br label %4, !dbg !242

4:                                                ; preds = %1
  br label %5, !dbg !243

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !245
  %7 = trunc i8 %6 to i1, !dbg !245
  br label %8, !dbg !245

8:                                                ; preds = %5
  br label %9, !dbg !247

9:                                                ; preds = %8
  br label %10, !dbg !245

10:                                               ; preds = %9
  br label %11, !dbg !243

11:                                               ; preds = %10
  ret void, !dbg !249
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @caslock_acquire(ptr noundef %0) #0 !dbg !250 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !253, !DIExpression(), !254)
  %3 = load ptr, ptr %2, align 8, !dbg !255
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !256
  %5 = call i32 @vatomic32_await_eq_set_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !257
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !259 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !260, !DIExpression(), !261)
  br label %3, !dbg !262

3:                                                ; preds = %1
  br label %4, !dbg !263

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !265
  br label %6, !dbg !265

6:                                                ; preds = %4
  br label %7, !dbg !267

7:                                                ; preds = %6
  br label %8, !dbg !265

8:                                                ; preds = %7
  br label %9, !dbg !263

9:                                                ; preds = %8
  call void @caslock_release(ptr noundef @lock), !dbg !269
  ret void, !dbg !270
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @caslock_release(ptr noundef %0) #0 !dbg !271 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !272, !DIExpression(), !273)
  %3 = load ptr, ptr %2, align 8, !dbg !274
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !275
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !276
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !278 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !283, !DIExpression(), !284)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !285, !DIExpression(), !286)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !287, !DIExpression(), !288)
    #dbg_declare(ptr %7, !289, !DIExpression(), !290)
    #dbg_declare(ptr %8, !291, !DIExpression(), !292)
  %9 = load i32, ptr %6, align 4, !dbg !293
  %10 = load i32, ptr %5, align 4, !dbg !294
  %11 = load ptr, ptr %4, align 8, !dbg !295
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !296
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !297, !srcloc !298
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !297
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !297
  store i32 %14, ptr %7, align 4, !dbg !297
  store i32 %15, ptr %8, align 4, !dbg !297
  %16 = load i32, ptr %7, align 4, !dbg !299
  ret i32 %16, !dbg !300
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_set_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !301 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !303, !DIExpression(), !304)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !305, !DIExpression(), !306)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !307, !DIExpression(), !308)
  br label %7, !dbg !309

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 8, !dbg !310
  %9 = load i32, ptr %5, align 4, !dbg !312
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !313
  br label %11, !dbg !314

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8, !dbg !315
  %13 = load i32, ptr %5, align 4, !dbg !316
  %14 = load i32, ptr %6, align 4, !dbg !317
  %15 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !318
  %16 = load i32, ptr %5, align 4, !dbg !319
  %17 = icmp ne i32 %15, %16, !dbg !320
  br i1 %17, label %7, label %18, !dbg !314, !llvm.loop !321

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !323
  ret i32 %19, !dbg !324
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !325 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !331, !DIExpression(), !332)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !333, !DIExpression(), !334)
    #dbg_declare(ptr %5, !335, !DIExpression(), !336)
  %6 = load i32, ptr %4, align 4, !dbg !337
  %7 = load ptr, ptr %3, align 8, !dbg !338
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !339
  %9 = call i32 asm sideeffect "ldr ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !340, !srcloc !341
  store i32 %9, ptr %5, align 4, !dbg !340
  %10 = load i32, ptr %5, align 4, !dbg !342
  ret i32 %10, !dbg !343
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !344 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !347, !DIExpression(), !348)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !349, !DIExpression(), !350)
  %5 = load i32, ptr %4, align 4, !dbg !351
  %6 = load ptr, ptr %3, align 8, !dbg !352
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !353
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !354, !srcloc !355
  ret void, !dbg !356
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!54, !55, !56, !57, !58, !59, !60}
!llvm.ident = !{!61}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !14, line: 105, type: !46, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !11, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/caslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4ce40ddb70bd2ebe6cd7e2c2b72a8604")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !{!12, !19, !24, !28, !33, !0, !52}
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !15, isLocal: true, isDefinition: true)
!14 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 136, elements: !17)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !{!18}
!18 = !DISubrange(count: 17)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 408, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 51)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !17)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !14, line: 118, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 176, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 22)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !35, line: 11, type: !36, isLocal: false, isDefinition: true)
!35 = !DIFile(filename: "libvsync/test/spinlock/caslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "4ce40ddb70bd2ebe6cd7e2c2b72a8604")
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "caslock_t", file: !37, line: 22, baseType: !38)
!37 = !DIFile(filename: "libvsync/include/vsync/spinlock/caslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9bdc916cb4c7f37ddf64021d12109a8a")
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "caslock_s", file: !37, line: 20, size: 32, elements: !39)
!39 = !{!40}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !38, file: !37, line: 21, baseType: !41, size: 32, align: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !42, line: 35, baseType: !43)
!42 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !42, line: 33, size: 32, align: 32, elements: !44)
!44 = !{!45}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !43, file: !42, line: 34, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !47)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !48, line: 26, baseType: !49)
!48 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !50, line: 42, baseType: !51)
!50 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!51 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !14, line: 106, type: !46, isLocal: true, isDefinition: true)
!54 = !{i32 7, !"Dwarf Version", i32 5}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"uwtable", i32 2}
!60 = !{i32 7, !"frame-pointer", i32 1}
!61 = !{!"Debian clang version 19.1.7 (3+b1)"}
!62 = distinct !DISubprogram(name: "init", scope: !14, file: !14, line: 73, type: !63, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!63 = !DISubroutineType(types: !64)
!64 = !{null}
!65 = !DILocation(line: 75, column: 1, scope: !62)
!66 = distinct !DISubprogram(name: "post", scope: !14, file: !14, line: 82, type: !63, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 84, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "fini", scope: !14, file: !14, line: 91, type: !63, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 93, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "cs", scope: !14, file: !14, line: 109, type: !63, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!71 = !DILocation(line: 111, column: 11, scope: !70)
!72 = !DILocation(line: 112, column: 11, scope: !70)
!73 = !DILocation(line: 113, column: 1, scope: !70)
!74 = distinct !DISubprogram(name: "check", scope: !14, file: !14, line: 115, type: !63, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!75 = !DILocation(line: 117, column: 5, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !14, line: 117, column: 5)
!77 = distinct !DILexicalBlock(scope: !74, file: !14, line: 117, column: 5)
!78 = !DILocation(line: 117, column: 5, scope: !77)
!79 = !DILocation(line: 118, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !81, file: !14, line: 118, column: 5)
!81 = distinct !DILexicalBlock(scope: !74, file: !14, line: 118, column: 5)
!82 = !DILocation(line: 118, column: 5, scope: !81)
!83 = !DILocation(line: 119, column: 1, scope: !74)
!84 = distinct !DISubprogram(name: "main", scope: !14, file: !14, line: 145, type: !85, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!85 = !DISubroutineType(types: !86)
!86 = !{!87}
!87 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!88 = !{}
!89 = !DILocalVariable(name: "t", scope: !84, file: !14, line: 147, type: !90)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 192, elements: !93)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !92, line: 27, baseType: !10)
!92 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!93 = !{!94}
!94 = !DISubrange(count: 3)
!95 = !DILocation(line: 147, column: 15, scope: !84)
!96 = !DILocation(line: 154, column: 5, scope: !84)
!97 = !DILocalVariable(name: "i", scope: !98, file: !14, line: 156, type: !6)
!98 = distinct !DILexicalBlock(scope: !84, file: !14, line: 156, column: 5)
!99 = !DILocation(line: 156, column: 21, scope: !98)
!100 = !DILocation(line: 156, column: 10, scope: !98)
!101 = !DILocation(line: 156, column: 28, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !14, line: 156, column: 5)
!103 = !DILocation(line: 156, column: 30, scope: !102)
!104 = !DILocation(line: 156, column: 5, scope: !98)
!105 = !DILocation(line: 157, column: 33, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !14, line: 156, column: 47)
!107 = !DILocation(line: 157, column: 31, scope: !106)
!108 = !DILocation(line: 157, column: 53, scope: !106)
!109 = !DILocation(line: 157, column: 45, scope: !106)
!110 = !DILocation(line: 157, column: 15, scope: !106)
!111 = !DILocation(line: 158, column: 5, scope: !106)
!112 = !DILocation(line: 156, column: 43, scope: !102)
!113 = !DILocation(line: 156, column: 5, scope: !102)
!114 = distinct !{!114, !104, !115, !116}
!115 = !DILocation(line: 158, column: 5, scope: !98)
!116 = !{!"llvm.loop.mustprogress"}
!117 = !DILocation(line: 160, column: 5, scope: !84)
!118 = !DILocalVariable(name: "i", scope: !119, file: !14, line: 162, type: !6)
!119 = distinct !DILexicalBlock(scope: !84, file: !14, line: 162, column: 5)
!120 = !DILocation(line: 162, column: 21, scope: !119)
!121 = !DILocation(line: 162, column: 10, scope: !119)
!122 = !DILocation(line: 162, column: 28, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !14, line: 162, column: 5)
!124 = !DILocation(line: 162, column: 30, scope: !123)
!125 = !DILocation(line: 162, column: 5, scope: !119)
!126 = !DILocation(line: 163, column: 30, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !14, line: 162, column: 47)
!128 = !DILocation(line: 163, column: 28, scope: !127)
!129 = !DILocation(line: 163, column: 15, scope: !127)
!130 = !DILocation(line: 164, column: 5, scope: !127)
!131 = !DILocation(line: 162, column: 43, scope: !123)
!132 = !DILocation(line: 162, column: 5, scope: !123)
!133 = distinct !{!133, !125, !134, !116}
!134 = !DILocation(line: 164, column: 5, scope: !119)
!135 = !DILocation(line: 171, column: 5, scope: !84)
!136 = !DILocation(line: 172, column: 5, scope: !84)
!137 = !DILocation(line: 174, column: 5, scope: !84)
!138 = distinct !DISubprogram(name: "run", scope: !14, file: !14, line: 123, type: !139, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!139 = !DISubroutineType(types: !140)
!140 = !{!5, !5}
!141 = !DILocalVariable(name: "arg", arg: 1, scope: !138, file: !14, line: 123, type: !5)
!142 = !DILocation(line: 123, column: 11, scope: !138)
!143 = !DILocalVariable(name: "tid", scope: !138, file: !14, line: 125, type: !46)
!144 = !DILocation(line: 125, column: 15, scope: !138)
!145 = !DILocation(line: 125, column: 33, scope: !138)
!146 = !DILocation(line: 125, column: 21, scope: !138)
!147 = !DILocalVariable(name: "i", scope: !148, file: !14, line: 129, type: !87)
!148 = distinct !DILexicalBlock(scope: !138, file: !14, line: 129, column: 5)
!149 = !DILocation(line: 129, column: 14, scope: !148)
!150 = !DILocation(line: 129, column: 10, scope: !148)
!151 = !DILocation(line: 129, column: 21, scope: !152)
!152 = distinct !DILexicalBlock(scope: !148, file: !14, line: 129, column: 5)
!153 = !DILocation(line: 129, column: 23, scope: !152)
!154 = !DILocation(line: 129, column: 28, scope: !152)
!155 = !DILocation(line: 129, column: 31, scope: !152)
!156 = !DILocation(line: 0, scope: !152)
!157 = !DILocation(line: 129, column: 5, scope: !148)
!158 = !DILocalVariable(name: "j", scope: !159, file: !14, line: 133, type: !87)
!159 = distinct !DILexicalBlock(scope: !160, file: !14, line: 133, column: 9)
!160 = distinct !DILexicalBlock(scope: !152, file: !14, line: 129, column: 63)
!161 = !DILocation(line: 133, column: 18, scope: !159)
!162 = !DILocation(line: 133, column: 14, scope: !159)
!163 = !DILocation(line: 133, column: 25, scope: !164)
!164 = distinct !DILexicalBlock(scope: !159, file: !14, line: 133, column: 9)
!165 = !DILocation(line: 133, column: 27, scope: !164)
!166 = !DILocation(line: 133, column: 32, scope: !164)
!167 = !DILocation(line: 133, column: 35, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 133, column: 9, scope: !159)
!170 = !DILocation(line: 134, column: 21, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !14, line: 133, column: 67)
!172 = !DILocation(line: 134, column: 13, scope: !171)
!173 = !DILocation(line: 135, column: 13, scope: !171)
!174 = !DILocation(line: 136, column: 9, scope: !171)
!175 = !DILocation(line: 133, column: 63, scope: !164)
!176 = !DILocation(line: 133, column: 9, scope: !164)
!177 = distinct !{!177, !169, !178, !116}
!178 = !DILocation(line: 136, column: 9, scope: !159)
!179 = !DILocalVariable(name: "j", scope: !180, file: !14, line: 137, type: !87)
!180 = distinct !DILexicalBlock(scope: !160, file: !14, line: 137, column: 9)
!181 = !DILocation(line: 137, column: 18, scope: !180)
!182 = !DILocation(line: 137, column: 14, scope: !180)
!183 = !DILocation(line: 137, column: 25, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !14, line: 137, column: 9)
!185 = !DILocation(line: 137, column: 27, scope: !184)
!186 = !DILocation(line: 137, column: 32, scope: !184)
!187 = !DILocation(line: 137, column: 35, scope: !184)
!188 = !DILocation(line: 0, scope: !184)
!189 = !DILocation(line: 137, column: 9, scope: !180)
!190 = !DILocation(line: 138, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !184, file: !14, line: 137, column: 67)
!192 = !DILocation(line: 138, column: 13, scope: !191)
!193 = !DILocation(line: 139, column: 9, scope: !191)
!194 = !DILocation(line: 137, column: 63, scope: !184)
!195 = !DILocation(line: 137, column: 9, scope: !184)
!196 = distinct !{!196, !189, !197, !116}
!197 = !DILocation(line: 139, column: 9, scope: !180)
!198 = !DILocation(line: 140, column: 5, scope: !160)
!199 = !DILocation(line: 129, column: 59, scope: !152)
!200 = !DILocation(line: 129, column: 5, scope: !152)
!201 = distinct !{!201, !157, !202, !116}
!202 = !DILocation(line: 140, column: 5, scope: !148)
!203 = !DILocation(line: 141, column: 5, scope: !138)
!204 = distinct !DISubprogram(name: "acquire", scope: !35, file: !35, line: 14, type: !205, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !46}
!207 = !DILocalVariable(name: "tid", arg: 1, scope: !204, file: !35, line: 14, type: !46)
!208 = !DILocation(line: 14, column: 19, scope: !204)
!209 = !DILocation(line: 16, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !204, file: !35, line: 16, column: 9)
!211 = !DILocation(line: 16, column: 13, scope: !210)
!212 = !DILocation(line: 16, column: 9, scope: !204)
!213 = !DILocalVariable(name: "acquired", scope: !214, file: !35, line: 18, type: !215)
!214 = distinct !DILexicalBlock(scope: !210, file: !35, line: 16, column: 30)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !216)
!216 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!217 = !DILocation(line: 18, column: 17, scope: !214)
!218 = !DILocation(line: 18, column: 28, scope: !214)
!219 = !DILocation(line: 19, column: 29, scope: !214)
!220 = !DILocation(line: 19, column: 9, scope: !214)
!221 = !DILocation(line: 23, column: 5, scope: !214)
!222 = !DILocation(line: 24, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !210, file: !35, line: 23, column: 12)
!224 = !DILocation(line: 26, column: 1, scope: !204)
!225 = distinct !DISubprogram(name: "caslock_tryacquire", scope: !37, file: !37, line: 59, type: !226, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!226 = !DISubroutineType(types: !227)
!227 = !{!215, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!229 = !DILocalVariable(name: "l", arg: 1, scope: !225, file: !37, line: 59, type: !228)
!230 = !DILocation(line: 59, column: 31, scope: !225)
!231 = !DILocation(line: 61, column: 35, scope: !225)
!232 = !DILocation(line: 61, column: 38, scope: !225)
!233 = !DILocation(line: 61, column: 12, scope: !225)
!234 = !DILocation(line: 61, column: 50, scope: !225)
!235 = !DILocation(line: 61, column: 5, scope: !225)
!236 = distinct !DISubprogram(name: "verification_assume", scope: !237, file: !237, line: 123, type: !238, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!237 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!238 = !DISubroutineType(types: !239)
!239 = !{null, !215}
!240 = !DILocalVariable(name: "condition", arg: 1, scope: !236, file: !237, line: 123, type: !215)
!241 = !DILocation(line: 123, column: 29, scope: !236)
!242 = !DILocation(line: 125, column: 5, scope: !236)
!243 = !DILocation(line: 125, column: 5, scope: !244)
!244 = distinct !DILexicalBlock(scope: !236, file: !237, line: 125, column: 5)
!245 = !DILocation(line: 125, column: 5, scope: !246)
!246 = distinct !DILexicalBlock(scope: !244, file: !237, line: 125, column: 5)
!247 = !DILocation(line: 125, column: 5, scope: !248)
!248 = distinct !DILexicalBlock(scope: !246, file: !237, line: 125, column: 5)
!249 = !DILocation(line: 126, column: 1, scope: !236)
!250 = distinct !DISubprogram(name: "caslock_acquire", scope: !37, file: !37, line: 47, type: !251, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !228}
!253 = !DILocalVariable(name: "l", arg: 1, scope: !250, file: !37, line: 47, type: !228)
!254 = !DILocation(line: 47, column: 28, scope: !250)
!255 = !DILocation(line: 49, column: 33, scope: !250)
!256 = !DILocation(line: 49, column: 36, scope: !250)
!257 = !DILocation(line: 49, column: 5, scope: !250)
!258 = !DILocation(line: 50, column: 1, scope: !250)
!259 = distinct !DISubprogram(name: "release", scope: !35, file: !35, line: 29, type: !205, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!260 = !DILocalVariable(name: "tid", arg: 1, scope: !259, file: !35, line: 29, type: !46)
!261 = !DILocation(line: 29, column: 19, scope: !259)
!262 = !DILocation(line: 31, column: 5, scope: !259)
!263 = !DILocation(line: 31, column: 5, scope: !264)
!264 = distinct !DILexicalBlock(scope: !259, file: !35, line: 31, column: 5)
!265 = !DILocation(line: 31, column: 5, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !35, line: 31, column: 5)
!267 = !DILocation(line: 31, column: 5, scope: !268)
!268 = distinct !DILexicalBlock(scope: !266, file: !35, line: 31, column: 5)
!269 = !DILocation(line: 32, column: 5, scope: !259)
!270 = !DILocation(line: 33, column: 1, scope: !259)
!271 = distinct !DISubprogram(name: "caslock_release", scope: !37, file: !37, line: 69, type: !251, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!272 = !DILocalVariable(name: "l", arg: 1, scope: !271, file: !37, line: 69, type: !228)
!273 = !DILocation(line: 69, column: 28, scope: !271)
!274 = !DILocation(line: 71, column: 26, scope: !271)
!275 = !DILocation(line: 71, column: 29, scope: !271)
!276 = !DILocation(line: 71, column: 5, scope: !271)
!277 = !DILocation(line: 72, column: 1, scope: !271)
!278 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !279, file: !279, line: 312, type: !280, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!279 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!280 = !DISubroutineType(types: !281)
!281 = !{!46, !282, !46, !46}
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!283 = !DILocalVariable(name: "a", arg: 1, scope: !278, file: !279, line: 312, type: !282)
!284 = !DILocation(line: 312, column: 36, scope: !278)
!285 = !DILocalVariable(name: "e", arg: 2, scope: !278, file: !279, line: 312, type: !46)
!286 = !DILocation(line: 312, column: 49, scope: !278)
!287 = !DILocalVariable(name: "v", arg: 3, scope: !278, file: !279, line: 312, type: !46)
!288 = !DILocation(line: 312, column: 62, scope: !278)
!289 = !DILocalVariable(name: "oldv", scope: !278, file: !279, line: 314, type: !46)
!290 = !DILocation(line: 314, column: 15, scope: !278)
!291 = !DILocalVariable(name: "tmp", scope: !278, file: !279, line: 315, type: !46)
!292 = !DILocation(line: 315, column: 15, scope: !278)
!293 = !DILocation(line: 326, column: 22, scope: !278)
!294 = !DILocation(line: 326, column: 36, scope: !278)
!295 = !DILocation(line: 326, column: 48, scope: !278)
!296 = !DILocation(line: 326, column: 51, scope: !278)
!297 = !DILocation(line: 316, column: 5, scope: !278)
!298 = !{i64 457880, i64 457914, i64 457929, i64 457962, i64 457996, i64 458016, i64 458058, i64 458087}
!299 = !DILocation(line: 328, column: 12, scope: !278)
!300 = !DILocation(line: 328, column: 5, scope: !278)
!301 = distinct !DISubprogram(name: "vatomic32_await_eq_set_acq", scope: !302, file: !302, line: 7304, type: !280, scopeLine: 7305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!302 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!303 = !DILocalVariable(name: "a", arg: 1, scope: !301, file: !302, line: 7304, type: !282)
!304 = !DILocation(line: 7304, column: 41, scope: !301)
!305 = !DILocalVariable(name: "c", arg: 2, scope: !301, file: !302, line: 7304, type: !46)
!306 = !DILocation(line: 7304, column: 54, scope: !301)
!307 = !DILocalVariable(name: "v", arg: 3, scope: !301, file: !302, line: 7304, type: !46)
!308 = !DILocation(line: 7304, column: 67, scope: !301)
!309 = !DILocation(line: 7306, column: 5, scope: !301)
!310 = !DILocation(line: 7307, column: 38, scope: !311)
!311 = distinct !DILexicalBlock(scope: !301, file: !302, line: 7306, column: 8)
!312 = !DILocation(line: 7307, column: 41, scope: !311)
!313 = !DILocation(line: 7307, column: 15, scope: !311)
!314 = !DILocation(line: 7308, column: 5, scope: !311)
!315 = !DILocation(line: 7308, column: 36, scope: !301)
!316 = !DILocation(line: 7308, column: 39, scope: !301)
!317 = !DILocation(line: 7308, column: 42, scope: !301)
!318 = !DILocation(line: 7308, column: 14, scope: !301)
!319 = !DILocation(line: 7308, column: 48, scope: !301)
!320 = !DILocation(line: 7308, column: 45, scope: !301)
!321 = distinct !{!321, !309, !322, !116}
!322 = !DILocation(line: 7308, column: 49, scope: !301)
!323 = !DILocation(line: 7309, column: 12, scope: !301)
!324 = !DILocation(line: 7309, column: 5, scope: !301)
!325 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !326, file: !326, line: 884, type: !327, scopeLine: 885, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!326 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!327 = !DISubroutineType(types: !328)
!328 = !{!46, !329, !46}
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 64)
!330 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !41)
!331 = !DILocalVariable(name: "a", arg: 1, scope: !325, file: !326, line: 884, type: !329)
!332 = !DILocation(line: 884, column: 43, scope: !325)
!333 = !DILocalVariable(name: "v", arg: 2, scope: !325, file: !326, line: 884, type: !46)
!334 = !DILocation(line: 884, column: 56, scope: !325)
!335 = !DILocalVariable(name: "val", scope: !325, file: !326, line: 886, type: !46)
!336 = !DILocation(line: 886, column: 15, scope: !325)
!337 = !DILocation(line: 900, column: 21, scope: !325)
!338 = !DILocation(line: 900, column: 33, scope: !325)
!339 = !DILocation(line: 900, column: 36, scope: !325)
!340 = !DILocation(line: 887, column: 5, scope: !325)
!341 = !{i64 414772, i64 414803, i64 414836, i64 414856, i64 414873, i64 414894, i64 414909, i64 414925, i64 414956, i64 414990, i64 415010}
!342 = !DILocation(line: 902, column: 12, scope: !325)
!343 = !DILocation(line: 902, column: 5, scope: !325)
!344 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !326, file: !326, line: 228, type: !345, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!345 = !DISubroutineType(types: !346)
!346 = !{null, !282, !46}
!347 = !DILocalVariable(name: "a", arg: 1, scope: !344, file: !326, line: 228, type: !282)
!348 = !DILocation(line: 228, column: 34, scope: !344)
!349 = !DILocalVariable(name: "v", arg: 2, scope: !344, file: !326, line: 228, type: !46)
!350 = !DILocation(line: 228, column: 47, scope: !344)
!351 = !DILocation(line: 232, column: 32, scope: !344)
!352 = !DILocation(line: 232, column: 44, scope: !344)
!353 = !DILocation(line: 232, column: 47, scope: !344)
!354 = !DILocation(line: 230, column: 5, scope: !344)
!355 = !{i64 396889}
!356 = !DILocation(line: 234, column: 1, scope: !344)
