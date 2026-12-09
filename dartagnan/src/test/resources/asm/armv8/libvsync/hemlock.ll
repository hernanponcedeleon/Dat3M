; ModuleID = '/opt/libvsync/test/spinlock/hemlock.c'
source_filename = "/opt/libvsync/test/spinlock/hemlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.hemlock_s = type { %struct.vatomicptr_s, [120 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.hem_node_s = type { %struct.vatomicptr_s, [120 x i8] }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !56
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !23
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !30
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !35
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (4 + 1 + 0)\00", align 1, !dbg !39
@lock = dso_local global %struct.hemlock_s { %struct.vatomicptr_s zeroinitializer, [120 x i8] undef }, align 128, !dbg !44
@nodes = dso_local global [4 x %struct.hem_node_s] zeroinitializer, align 128, !dbg !51

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !72 {
  ret void, !dbg !75
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !76 {
  ret void, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !78 {
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !80 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !81
  %2 = add i32 %1, 1, !dbg !81
  store i32 %2, ptr @g_cs_x, align 4, !dbg !81
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !82
  %4 = add i32 %3, 1, !dbg !82
  store i32 %4, ptr @g_cs_y, align 4, !dbg !82
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !84 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !85
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !85
  %3 = icmp eq i32 %1, %2, !dbg !85
  br i1 %3, label %4, label %5, !dbg !88

4:                                                ; preds = %0
  br label %6, !dbg !88

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !85
  unreachable, !dbg !85

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !89
  %8 = icmp eq i32 %7, 5, !dbg !89
  br i1 %8, label %9, label %10, !dbg !92

9:                                                ; preds = %6
  br label %11, !dbg !92

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !89
  unreachable, !dbg !89

11:                                               ; preds = %9
  ret void, !dbg !93
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !94 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !99, !DIExpression(), !103)
  call void @init(), !dbg !104
    #dbg_declare(ptr %3, !105, !DIExpression(), !107)
  store i64 0, ptr %3, align 8, !dbg !107
  br label %5, !dbg !108

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !109
  %7 = icmp ult i64 %6, 4, !dbg !111
  br i1 %7, label %8, label %17, !dbg !112

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !113
  %10 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %9, !dbg !115
  %11 = load i64, ptr %3, align 8, !dbg !116
  %12 = inttoptr i64 %11 to ptr, !dbg !117
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !118
  br label %14, !dbg !119

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !120
  %16 = add i64 %15, 1, !dbg !120
  store i64 %16, ptr %3, align 8, !dbg !120
  br label %5, !dbg !121, !llvm.loop !122

17:                                               ; preds = %5
  call void @post(), !dbg !125
    #dbg_declare(ptr %4, !126, !DIExpression(), !128)
  store i64 0, ptr %4, align 8, !dbg !128
  br label %18, !dbg !129

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !130
  %20 = icmp ult i64 %19, 4, !dbg !132
  br i1 %20, label %21, label %29, !dbg !133

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !134
  %23 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %22, !dbg !136
  %24 = load i64, ptr %23, align 8, !dbg !136
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !137
  br label %26, !dbg !138

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !139
  %28 = add i64 %27, 1, !dbg !139
  store i64 %28, ptr %4, align 8, !dbg !139
  br label %18, !dbg !140, !llvm.loop !141

29:                                               ; preds = %18
  call void @check(), !dbg !143
  call void @fini(), !dbg !144
  ret i32 0, !dbg !145
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !146 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !149, !DIExpression(), !150)
    #dbg_declare(ptr %3, !151, !DIExpression(), !152)
  %7 = load ptr, ptr %2, align 8, !dbg !153
  %8 = ptrtoint ptr %7 to i64, !dbg !154
  %9 = trunc i64 %8 to i32, !dbg !154
  store i32 %9, ptr %3, align 4, !dbg !152
    #dbg_declare(ptr %4, !155, !DIExpression(), !157)
  store i32 0, ptr %4, align 4, !dbg !157
  br label %10, !dbg !158

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !159
  %12 = icmp eq i32 %11, 0, !dbg !161
  br i1 %12, label %22, label %13, !dbg !162

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !163
  %15 = icmp eq i32 %14, 1, !dbg !163
  br i1 %15, label %16, label %20, !dbg !163

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !163
  %18 = add i32 %17, 1, !dbg !163
  %19 = icmp ult i32 %18, 2, !dbg !163
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !164
  br label %22, !dbg !162

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !165

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !166, !DIExpression(), !169)
  store i32 0, ptr %5, align 4, !dbg !169
  br label %25, !dbg !170

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !171
  %27 = icmp eq i32 %26, 0, !dbg !173
  br i1 %27, label %37, label %28, !dbg !174

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !175
  %30 = icmp eq i32 %29, 1, !dbg !175
  br i1 %30, label %31, label %35, !dbg !175

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !175
  %33 = add i32 %32, 1, !dbg !175
  %34 = icmp ult i32 %33, 1, !dbg !175
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !176
  br label %37, !dbg !174

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !177

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !178
  call void @acquire(i32 noundef %40), !dbg !180
  call void @cs(), !dbg !181
  br label %41, !dbg !182

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !183
  %43 = add nsw i32 %42, 1, !dbg !183
  store i32 %43, ptr %5, align 4, !dbg !183
  br label %25, !dbg !184, !llvm.loop !185

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !187, !DIExpression(), !189)
  store i32 0, ptr %6, align 4, !dbg !189
  br label %45, !dbg !190

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !191
  %47 = icmp eq i32 %46, 0, !dbg !193
  br i1 %47, label %57, label %48, !dbg !194

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !195
  %50 = icmp eq i32 %49, 1, !dbg !195
  br i1 %50, label %51, label %55, !dbg !195

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !195
  %53 = add i32 %52, 1, !dbg !195
  %54 = icmp ult i32 %53, 1, !dbg !195
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !196
  br label %57, !dbg !194

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !197

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !198
  call void @release(i32 noundef %60), !dbg !200
  br label %61, !dbg !201

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !202
  %63 = add nsw i32 %62, 1, !dbg !202
  store i32 %63, ptr %6, align 4, !dbg !202
  br label %45, !dbg !203, !llvm.loop !204

64:                                               ; preds = %57
  br label %65, !dbg !206

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !207
  %67 = add nsw i32 %66, 1, !dbg !207
  store i32 %67, ptr %4, align 4, !dbg !207
  br label %10, !dbg !208, !llvm.loop !209

68:                                               ; preds = %22
  ret ptr null, !dbg !211
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !212 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !215, !DIExpression(), !216)
  %4 = load i32, ptr %2, align 4, !dbg !217
  %5 = icmp eq i32 %4, 3, !dbg !219
  br i1 %5, label %6, label %15, !dbg !220

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !221, !DIExpression(), !225)
  %7 = load i32, ptr %2, align 4, !dbg !226
  %8 = zext i32 %7 to i64, !dbg !227
  %9 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i64 0, i64 %8, !dbg !227
  %10 = call i32 @hemlock_tryacquire(ptr noundef @lock, ptr noundef %9), !dbg !228
  %11 = icmp ne i32 %10, 0, !dbg !228
  %12 = zext i1 %11 to i8, !dbg !225
  store i8 %12, ptr %3, align 1, !dbg !225
  %13 = load i8, ptr %3, align 1, !dbg !229
  %14 = trunc i8 %13 to i1, !dbg !229
  call void @verification_assume(i1 noundef %14), !dbg !230
  br label %19, !dbg !231

15:                                               ; preds = %1
  %16 = load i32, ptr %2, align 4, !dbg !232
  %17 = zext i32 %16 to i64, !dbg !234
  %18 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i64 0, i64 %17, !dbg !234
  call void @hemlock_acquire(ptr noundef @lock, ptr noundef %18), !dbg !235
  br label %19

19:                                               ; preds = %15, %6
  ret void, !dbg !236
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @hemlock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !237 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !241, !DIExpression(), !242)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !243, !DIExpression(), !244)
    #dbg_declare(ptr %5, !245, !DIExpression(), !246)
  store ptr null, ptr %5, align 8, !dbg !246
  %6 = load ptr, ptr %4, align 8, !dbg !247
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !248
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !249
  %8 = load ptr, ptr %3, align 8, !dbg !250
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !251
  %10 = load ptr, ptr %4, align 8, !dbg !252
  %11 = call ptr @vatomicptr_cmpxchg_acq(ptr noundef %9, ptr noundef null, ptr noundef %10), !dbg !253
  store ptr %11, ptr %5, align 8, !dbg !254
  %12 = load ptr, ptr %5, align 8, !dbg !255
  %13 = icmp eq ptr %12, null, !dbg !256
  %14 = zext i1 %13 to i32, !dbg !256
  ret i32 %14, !dbg !257
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_assume(i1 noundef %0) #0 !dbg !258 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !262, !DIExpression(), !263)
  br label %4, !dbg !264

4:                                                ; preds = %1
  br label %5, !dbg !265

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !267
  %7 = trunc i8 %6 to i1, !dbg !267
  br label %8, !dbg !267

8:                                                ; preds = %5
  br label %9, !dbg !269

9:                                                ; preds = %8
  br label %10, !dbg !267

10:                                               ; preds = %9
  br label %11, !dbg !265

11:                                               ; preds = %10
  ret void, !dbg !271
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @hemlock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !272 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !275, !DIExpression(), !276)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !277, !DIExpression(), !278)
    #dbg_declare(ptr %5, !279, !DIExpression(), !280)
  store ptr null, ptr %5, align 8, !dbg !280
  %6 = load ptr, ptr %4, align 8, !dbg !281
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !282
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !283
  %8 = load ptr, ptr %3, align 8, !dbg !284
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !285
  %10 = load ptr, ptr %4, align 8, !dbg !286
  %11 = call ptr @vatomicptr_xchg(ptr noundef %9, ptr noundef %10), !dbg !287
  store ptr %11, ptr %5, align 8, !dbg !288
  %12 = load ptr, ptr %5, align 8, !dbg !289
  %13 = icmp eq ptr %12, null, !dbg !291
  br i1 %13, label %14, label %15, !dbg !292

14:                                               ; preds = %2
  br label %22, !dbg !293

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 8, !dbg !295
  %17 = getelementptr inbounds %struct.hem_node_s, ptr %16, i32 0, i32 0, !dbg !296
  %18 = load ptr, ptr %3, align 8, !dbg !297
  %19 = call ptr @vatomicptr_await_eq_acq(ptr noundef %17, ptr noundef %18), !dbg !298
  %20 = load ptr, ptr %5, align 8, !dbg !299
  %21 = getelementptr inbounds %struct.hem_node_s, ptr %20, i32 0, i32 0, !dbg !300
  call void @vatomicptr_write_rlx(ptr noundef %21, ptr noundef null), !dbg !301
  br label %22, !dbg !302

22:                                               ; preds = %15, %14
  ret void, !dbg !302
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !303 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !304, !DIExpression(), !305)
  %3 = load i32, ptr %2, align 4, !dbg !306
  %4 = zext i32 %3 to i64, !dbg !307
  %5 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i64 0, i64 %4, !dbg !307
  call void @hemlock_release(ptr noundef @lock, ptr noundef %5), !dbg !308
  ret void, !dbg !309
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @hemlock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !310 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !311, !DIExpression(), !312)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !313, !DIExpression(), !314)
  %5 = load ptr, ptr %3, align 8, !dbg !315
  %6 = getelementptr inbounds %struct.hemlock_s, ptr %5, i32 0, i32 0, !dbg !317
  %7 = call ptr @vatomicptr_read_rlx(ptr noundef %6), !dbg !318
  %8 = load ptr, ptr %4, align 8, !dbg !319
  %9 = icmp eq ptr %7, %8, !dbg !320
  br i1 %9, label %10, label %18, !dbg !321

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8, !dbg !322
  %12 = getelementptr inbounds %struct.hemlock_s, ptr %11, i32 0, i32 0, !dbg !323
  %13 = load ptr, ptr %4, align 8, !dbg !324
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !325
  %15 = load ptr, ptr %4, align 8, !dbg !326
  %16 = icmp eq ptr %14, %15, !dbg !327
  br i1 %16, label %17, label %18, !dbg !328

17:                                               ; preds = %10
  br label %25, !dbg !329

18:                                               ; preds = %10, %2
  %19 = load ptr, ptr %4, align 8, !dbg !331
  %20 = getelementptr inbounds %struct.hem_node_s, ptr %19, i32 0, i32 0, !dbg !332
  %21 = load ptr, ptr %3, align 8, !dbg !333
  call void @vatomicptr_write_rel(ptr noundef %20, ptr noundef %21), !dbg !334
  %22 = load ptr, ptr %4, align 8, !dbg !335
  %23 = getelementptr inbounds %struct.hem_node_s, ptr %22, i32 0, i32 0, !dbg !336
  %24 = call ptr @vatomicptr_await_eq_rlx(ptr noundef %23, ptr noundef null), !dbg !337
  br label %25, !dbg !338

25:                                               ; preds = %18, %17
  ret void, !dbg !338
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !339 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !344, !DIExpression(), !345)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !346, !DIExpression(), !347)
  %5 = load ptr, ptr %4, align 8, !dbg !348
  %6 = load ptr, ptr %3, align 8, !dbg !349
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !350
  call void asm sideeffect "str ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !351, !srcloc !352
  ret void, !dbg !353
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_acq(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !354 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !358, !DIExpression(), !359)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !360, !DIExpression(), !361)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !362, !DIExpression(), !363)
    #dbg_declare(ptr %7, !364, !DIExpression(), !365)
    #dbg_declare(ptr %8, !366, !DIExpression(), !367)
  %9 = load ptr, ptr %6, align 8, !dbg !368
  %10 = load ptr, ptr %5, align 8, !dbg !369
  %11 = load ptr, ptr %4, align 8, !dbg !370
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !371
  %13 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:x}, $4\0Acmp ${0:x}, ${3:x}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:x}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !372, !srcloc !373
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !372
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !372
  store ptr %14, ptr %7, align 8, !dbg !372
  store i32 %15, ptr %8, align 4, !dbg !372
  %16 = load ptr, ptr %7, align 8, !dbg !374
  ret ptr %16, !dbg !375
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !376 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !379, !DIExpression(), !380)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !381, !DIExpression(), !382)
    #dbg_declare(ptr %5, !383, !DIExpression(), !384)
    #dbg_declare(ptr %6, !385, !DIExpression(), !386)
  %7 = load ptr, ptr %4, align 8, !dbg !387
  %8 = load ptr, ptr %3, align 8, !dbg !388
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !389
  %10 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldaxr ${0:x}, $3\0Astlxr  ${1:w}, ${2:x}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !390, !srcloc !391
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !390
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !390
  store ptr %11, ptr %5, align 8, !dbg !390
  store i32 %12, ptr %6, align 4, !dbg !390
  %13 = load ptr, ptr %5, align 8, !dbg !392
  ret ptr %13, !dbg !393
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_eq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !394 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !399, !DIExpression(), !400)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !401, !DIExpression(), !402)
    #dbg_declare(ptr %5, !403, !DIExpression(), !404)
  %6 = load ptr, ptr %4, align 8, !dbg !405
  %7 = load ptr, ptr %3, align 8, !dbg !406
  %8 = getelementptr inbounds %struct.vatomicptr_s, ptr %7, i32 0, i32 0, !dbg !407
  %9 = call ptr asm sideeffect "ldar ${0:x}, $2\0Acmp ${0:x}, ${1:x}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:x}, $2\0Acmp ${0:x},  ${1:x}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(ptr %6, ptr elementtype(ptr) %8) #5, !dbg !408, !srcloc !409
  store ptr %9, ptr %5, align 8, !dbg !408
  %10 = load ptr, ptr %5, align 8, !dbg !410
  ret ptr %10, !dbg !411
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !412 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !415, !DIExpression(), !416)
    #dbg_declare(ptr %3, !417, !DIExpression(), !418)
  %4 = load ptr, ptr %2, align 8, !dbg !419
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !420
  %6 = call ptr asm sideeffect "ldr ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !421, !srcloc !422
  store ptr %6, ptr %3, align 8, !dbg !421
  %7 = load ptr, ptr %3, align 8, !dbg !423
  ret ptr %7, !dbg !424
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !425 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !426, !DIExpression(), !427)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !428, !DIExpression(), !429)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !430, !DIExpression(), !431)
    #dbg_declare(ptr %7, !432, !DIExpression(), !433)
    #dbg_declare(ptr %8, !434, !DIExpression(), !435)
  %9 = load ptr, ptr %6, align 8, !dbg !436
  %10 = load ptr, ptr %5, align 8, !dbg !437
  %11 = load ptr, ptr %4, align 8, !dbg !438
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !439
  %13 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:x}, $4\0Acmp ${0:x}, ${3:x}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:x}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !440, !srcloc !441
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !440
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !440
  store ptr %14, ptr %7, align 8, !dbg !440
  store i32 %15, ptr %8, align 4, !dbg !440
  %16 = load ptr, ptr %7, align 8, !dbg !442
  ret ptr %16, !dbg !443
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !444 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !445, !DIExpression(), !446)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !447, !DIExpression(), !448)
  %5 = load ptr, ptr %4, align 8, !dbg !449
  %6 = load ptr, ptr %3, align 8, !dbg !450
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !451
  call void asm sideeffect "stlr ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !452, !srcloc !453
  ret void, !dbg !454
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_eq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !455 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !456, !DIExpression(), !457)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !458, !DIExpression(), !459)
    #dbg_declare(ptr %5, !460, !DIExpression(), !461)
  %6 = load ptr, ptr %4, align 8, !dbg !462
  %7 = load ptr, ptr %3, align 8, !dbg !463
  %8 = getelementptr inbounds %struct.vatomicptr_s, ptr %7, i32 0, i32 0, !dbg !464
  %9 = call ptr asm sideeffect "ldr ${0:x}, $2\0Acmp ${0:x}, ${1:x}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:x}, $2\0Acmp ${0:x},  ${1:x}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(ptr %6, ptr elementtype(ptr) %8) #5, !dbg !465, !srcloc !466
  store ptr %9, ptr %5, align 8, !dbg !465
  %10 = load ptr, ptr %5, align 8, !dbg !467
  ret ptr %10, !dbg !468
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !25, line: 105, type: !58, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !22, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/hemlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "c89016400c50221a4dd9351a01fab5ae")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "hem_node_t", file: !13, line: 27, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/hemlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "356b911799ac43b020ee5905cae8d263")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hem_node_s", file: !13, line: 25, size: 1024, align: 1024, elements: !15)
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !14, file: !13, line: 26, baseType: !17, size: 64, align: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 64, align: 64, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 64)
!22 = !{!23, !30, !35, !39, !44, !51, !0, !56}
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !25, line: 117, type: !26, isLocal: true, isDefinition: true)
!25 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !28)
!27 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!28 = !{!29}
!29 = !DISubrange(count: 17)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !25, line: 117, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 408, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 51)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !25, line: 117, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !28)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !25, line: 118, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 176, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 22)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !46, line: 17, type: !47, isLocal: false, isDefinition: true)
!46 = !DIFile(filename: "libvsync/test/spinlock/hemlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "c89016400c50221a4dd9351a01fab5ae")
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "hemlock_t", file: !13, line: 32, baseType: !48)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hemlock_s", file: !13, line: 30, size: 1024, align: 1024, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !48, file: !13, line: 31, baseType: !17, size: 64, align: 64)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !46, line: 18, type: !53, isLocal: false, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 4096, align: 1024, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 4)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !25, line: 106, type: !58, isLocal: true, isDefinition: true)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !59)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !60, line: 26, baseType: !61)
!60 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !62, line: 42, baseType: !63)
!62 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!63 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!64 = !{i32 7, !"Dwarf Version", i32 5}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"uwtable", i32 2}
!70 = !{i32 7, !"frame-pointer", i32 1}
!71 = !{!"Debian clang version 19.1.7 (3+b1)"}
!72 = distinct !DISubprogram(name: "init", scope: !25, file: !25, line: 73, type: !73, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!73 = !DISubroutineType(types: !74)
!74 = !{null}
!75 = !DILocation(line: 75, column: 1, scope: !72)
!76 = distinct !DISubprogram(name: "post", scope: !25, file: !25, line: 82, type: !73, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!77 = !DILocation(line: 84, column: 1, scope: !76)
!78 = distinct !DISubprogram(name: "fini", scope: !25, file: !25, line: 91, type: !73, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!79 = !DILocation(line: 93, column: 1, scope: !78)
!80 = distinct !DISubprogram(name: "cs", scope: !25, file: !25, line: 109, type: !73, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!81 = !DILocation(line: 111, column: 11, scope: !80)
!82 = !DILocation(line: 112, column: 11, scope: !80)
!83 = !DILocation(line: 113, column: 1, scope: !80)
!84 = distinct !DISubprogram(name: "check", scope: !25, file: !25, line: 115, type: !73, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DILocation(line: 117, column: 5, scope: !86)
!86 = distinct !DILexicalBlock(scope: !87, file: !25, line: 117, column: 5)
!87 = distinct !DILexicalBlock(scope: !84, file: !25, line: 117, column: 5)
!88 = !DILocation(line: 117, column: 5, scope: !87)
!89 = !DILocation(line: 118, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !25, line: 118, column: 5)
!91 = distinct !DILexicalBlock(scope: !84, file: !25, line: 118, column: 5)
!92 = !DILocation(line: 118, column: 5, scope: !91)
!93 = !DILocation(line: 119, column: 1, scope: !84)
!94 = distinct !DISubprogram(name: "main", scope: !25, file: !25, line: 145, type: !95, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !98)
!95 = !DISubroutineType(types: !96)
!96 = !{!97}
!97 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!98 = !{}
!99 = !DILocalVariable(name: "t", scope: !94, file: !25, line: 147, type: !100)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !101, size: 256, elements: !54)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !102, line: 27, baseType: !10)
!102 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!103 = !DILocation(line: 147, column: 15, scope: !94)
!104 = !DILocation(line: 154, column: 5, scope: !94)
!105 = !DILocalVariable(name: "i", scope: !106, file: !25, line: 156, type: !6)
!106 = distinct !DILexicalBlock(scope: !94, file: !25, line: 156, column: 5)
!107 = !DILocation(line: 156, column: 21, scope: !106)
!108 = !DILocation(line: 156, column: 10, scope: !106)
!109 = !DILocation(line: 156, column: 28, scope: !110)
!110 = distinct !DILexicalBlock(scope: !106, file: !25, line: 156, column: 5)
!111 = !DILocation(line: 156, column: 30, scope: !110)
!112 = !DILocation(line: 156, column: 5, scope: !106)
!113 = !DILocation(line: 157, column: 33, scope: !114)
!114 = distinct !DILexicalBlock(scope: !110, file: !25, line: 156, column: 47)
!115 = !DILocation(line: 157, column: 31, scope: !114)
!116 = !DILocation(line: 157, column: 53, scope: !114)
!117 = !DILocation(line: 157, column: 45, scope: !114)
!118 = !DILocation(line: 157, column: 15, scope: !114)
!119 = !DILocation(line: 158, column: 5, scope: !114)
!120 = !DILocation(line: 156, column: 43, scope: !110)
!121 = !DILocation(line: 156, column: 5, scope: !110)
!122 = distinct !{!122, !112, !123, !124}
!123 = !DILocation(line: 158, column: 5, scope: !106)
!124 = !{!"llvm.loop.mustprogress"}
!125 = !DILocation(line: 160, column: 5, scope: !94)
!126 = !DILocalVariable(name: "i", scope: !127, file: !25, line: 162, type: !6)
!127 = distinct !DILexicalBlock(scope: !94, file: !25, line: 162, column: 5)
!128 = !DILocation(line: 162, column: 21, scope: !127)
!129 = !DILocation(line: 162, column: 10, scope: !127)
!130 = !DILocation(line: 162, column: 28, scope: !131)
!131 = distinct !DILexicalBlock(scope: !127, file: !25, line: 162, column: 5)
!132 = !DILocation(line: 162, column: 30, scope: !131)
!133 = !DILocation(line: 162, column: 5, scope: !127)
!134 = !DILocation(line: 163, column: 30, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !25, line: 162, column: 47)
!136 = !DILocation(line: 163, column: 28, scope: !135)
!137 = !DILocation(line: 163, column: 15, scope: !135)
!138 = !DILocation(line: 164, column: 5, scope: !135)
!139 = !DILocation(line: 162, column: 43, scope: !131)
!140 = !DILocation(line: 162, column: 5, scope: !131)
!141 = distinct !{!141, !133, !142, !124}
!142 = !DILocation(line: 164, column: 5, scope: !127)
!143 = !DILocation(line: 171, column: 5, scope: !94)
!144 = !DILocation(line: 172, column: 5, scope: !94)
!145 = !DILocation(line: 174, column: 5, scope: !94)
!146 = distinct !DISubprogram(name: "run", scope: !25, file: !25, line: 123, type: !147, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!147 = !DISubroutineType(types: !148)
!148 = !{!5, !5}
!149 = !DILocalVariable(name: "arg", arg: 1, scope: !146, file: !25, line: 123, type: !5)
!150 = !DILocation(line: 123, column: 11, scope: !146)
!151 = !DILocalVariable(name: "tid", scope: !146, file: !25, line: 125, type: !58)
!152 = !DILocation(line: 125, column: 15, scope: !146)
!153 = !DILocation(line: 125, column: 33, scope: !146)
!154 = !DILocation(line: 125, column: 21, scope: !146)
!155 = !DILocalVariable(name: "i", scope: !156, file: !25, line: 129, type: !97)
!156 = distinct !DILexicalBlock(scope: !146, file: !25, line: 129, column: 5)
!157 = !DILocation(line: 129, column: 14, scope: !156)
!158 = !DILocation(line: 129, column: 10, scope: !156)
!159 = !DILocation(line: 129, column: 21, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !25, line: 129, column: 5)
!161 = !DILocation(line: 129, column: 23, scope: !160)
!162 = !DILocation(line: 129, column: 28, scope: !160)
!163 = !DILocation(line: 129, column: 31, scope: !160)
!164 = !DILocation(line: 0, scope: !160)
!165 = !DILocation(line: 129, column: 5, scope: !156)
!166 = !DILocalVariable(name: "j", scope: !167, file: !25, line: 133, type: !97)
!167 = distinct !DILexicalBlock(scope: !168, file: !25, line: 133, column: 9)
!168 = distinct !DILexicalBlock(scope: !160, file: !25, line: 129, column: 63)
!169 = !DILocation(line: 133, column: 18, scope: !167)
!170 = !DILocation(line: 133, column: 14, scope: !167)
!171 = !DILocation(line: 133, column: 25, scope: !172)
!172 = distinct !DILexicalBlock(scope: !167, file: !25, line: 133, column: 9)
!173 = !DILocation(line: 133, column: 27, scope: !172)
!174 = !DILocation(line: 133, column: 32, scope: !172)
!175 = !DILocation(line: 133, column: 35, scope: !172)
!176 = !DILocation(line: 0, scope: !172)
!177 = !DILocation(line: 133, column: 9, scope: !167)
!178 = !DILocation(line: 134, column: 21, scope: !179)
!179 = distinct !DILexicalBlock(scope: !172, file: !25, line: 133, column: 67)
!180 = !DILocation(line: 134, column: 13, scope: !179)
!181 = !DILocation(line: 135, column: 13, scope: !179)
!182 = !DILocation(line: 136, column: 9, scope: !179)
!183 = !DILocation(line: 133, column: 63, scope: !172)
!184 = !DILocation(line: 133, column: 9, scope: !172)
!185 = distinct !{!185, !177, !186, !124}
!186 = !DILocation(line: 136, column: 9, scope: !167)
!187 = !DILocalVariable(name: "j", scope: !188, file: !25, line: 137, type: !97)
!188 = distinct !DILexicalBlock(scope: !168, file: !25, line: 137, column: 9)
!189 = !DILocation(line: 137, column: 18, scope: !188)
!190 = !DILocation(line: 137, column: 14, scope: !188)
!191 = !DILocation(line: 137, column: 25, scope: !192)
!192 = distinct !DILexicalBlock(scope: !188, file: !25, line: 137, column: 9)
!193 = !DILocation(line: 137, column: 27, scope: !192)
!194 = !DILocation(line: 137, column: 32, scope: !192)
!195 = !DILocation(line: 137, column: 35, scope: !192)
!196 = !DILocation(line: 0, scope: !192)
!197 = !DILocation(line: 137, column: 9, scope: !188)
!198 = !DILocation(line: 138, column: 21, scope: !199)
!199 = distinct !DILexicalBlock(scope: !192, file: !25, line: 137, column: 67)
!200 = !DILocation(line: 138, column: 13, scope: !199)
!201 = !DILocation(line: 139, column: 9, scope: !199)
!202 = !DILocation(line: 137, column: 63, scope: !192)
!203 = !DILocation(line: 137, column: 9, scope: !192)
!204 = distinct !{!204, !197, !205, !124}
!205 = !DILocation(line: 139, column: 9, scope: !188)
!206 = !DILocation(line: 140, column: 5, scope: !168)
!207 = !DILocation(line: 129, column: 59, scope: !160)
!208 = !DILocation(line: 129, column: 5, scope: !160)
!209 = distinct !{!209, !165, !210, !124}
!210 = !DILocation(line: 140, column: 5, scope: !156)
!211 = !DILocation(line: 141, column: 5, scope: !146)
!212 = distinct !DISubprogram(name: "acquire", scope: !46, file: !46, line: 21, type: !213, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !98)
!213 = !DISubroutineType(types: !214)
!214 = !{null, !58}
!215 = !DILocalVariable(name: "tid", arg: 1, scope: !212, file: !46, line: 21, type: !58)
!216 = !DILocation(line: 21, column: 19, scope: !212)
!217 = !DILocation(line: 23, column: 9, scope: !218)
!218 = distinct !DILexicalBlock(scope: !212, file: !46, line: 23, column: 9)
!219 = !DILocation(line: 23, column: 13, scope: !218)
!220 = !DILocation(line: 23, column: 9, scope: !212)
!221 = !DILocalVariable(name: "acquired", scope: !222, file: !46, line: 25, type: !223)
!222 = distinct !DILexicalBlock(scope: !218, file: !46, line: 23, column: 30)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !224)
!224 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!225 = !DILocation(line: 25, column: 17, scope: !222)
!226 = !DILocation(line: 25, column: 61, scope: !222)
!227 = !DILocation(line: 25, column: 55, scope: !222)
!228 = !DILocation(line: 25, column: 28, scope: !222)
!229 = !DILocation(line: 26, column: 29, scope: !222)
!230 = !DILocation(line: 26, column: 9, scope: !222)
!231 = !DILocation(line: 30, column: 5, scope: !222)
!232 = !DILocation(line: 31, column: 39, scope: !233)
!233 = distinct !DILexicalBlock(scope: !218, file: !46, line: 30, column: 12)
!234 = !DILocation(line: 31, column: 33, scope: !233)
!235 = !DILocation(line: 31, column: 9, scope: !233)
!236 = !DILocation(line: 33, column: 1, scope: !212)
!237 = distinct !DISubprogram(name: "hemlock_tryacquire", scope: !13, file: !13, line: 59, type: !238, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!238 = !DISubroutineType(types: !239)
!239 = !{!97, !240, !11}
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!241 = !DILocalVariable(name: "l", arg: 1, scope: !237, file: !13, line: 59, type: !240)
!242 = !DILocation(line: 59, column: 31, scope: !237)
!243 = !DILocalVariable(name: "node", arg: 2, scope: !237, file: !13, line: 59, type: !11)
!244 = !DILocation(line: 59, column: 46, scope: !237)
!245 = !DILocalVariable(name: "pred", scope: !237, file: !13, line: 61, type: !11)
!246 = !DILocation(line: 61, column: 17, scope: !237)
!247 = !DILocation(line: 63, column: 27, scope: !237)
!248 = !DILocation(line: 63, column: 33, scope: !237)
!249 = !DILocation(line: 63, column: 5, scope: !237)
!250 = !DILocation(line: 64, column: 50, scope: !237)
!251 = !DILocation(line: 64, column: 53, scope: !237)
!252 = !DILocation(line: 64, column: 65, scope: !237)
!253 = !DILocation(line: 64, column: 26, scope: !237)
!254 = !DILocation(line: 64, column: 10, scope: !237)
!255 = !DILocation(line: 65, column: 12, scope: !237)
!256 = !DILocation(line: 65, column: 17, scope: !237)
!257 = !DILocation(line: 65, column: 5, scope: !237)
!258 = distinct !DISubprogram(name: "verification_assume", scope: !259, file: !259, line: 123, type: !260, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!259 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!260 = !DISubroutineType(types: !261)
!261 = !{null, !223}
!262 = !DILocalVariable(name: "condition", arg: 1, scope: !258, file: !259, line: 123, type: !223)
!263 = !DILocation(line: 123, column: 29, scope: !258)
!264 = !DILocation(line: 125, column: 5, scope: !258)
!265 = !DILocation(line: 125, column: 5, scope: !266)
!266 = distinct !DILexicalBlock(scope: !258, file: !259, line: 125, column: 5)
!267 = !DILocation(line: 125, column: 5, scope: !268)
!268 = distinct !DILexicalBlock(scope: !266, file: !259, line: 125, column: 5)
!269 = !DILocation(line: 125, column: 5, scope: !270)
!270 = distinct !DILexicalBlock(scope: !268, file: !259, line: 125, column: 5)
!271 = !DILocation(line: 126, column: 1, scope: !258)
!272 = distinct !DISubprogram(name: "hemlock_acquire", scope: !13, file: !13, line: 75, type: !273, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!273 = !DISubroutineType(types: !274)
!274 = !{null, !240, !11}
!275 = !DILocalVariable(name: "l", arg: 1, scope: !272, file: !13, line: 75, type: !240)
!276 = !DILocation(line: 75, column: 28, scope: !272)
!277 = !DILocalVariable(name: "node", arg: 2, scope: !272, file: !13, line: 75, type: !11)
!278 = !DILocation(line: 75, column: 43, scope: !272)
!279 = !DILocalVariable(name: "pred", scope: !272, file: !13, line: 77, type: !11)
!280 = !DILocation(line: 77, column: 17, scope: !272)
!281 = !DILocation(line: 79, column: 27, scope: !272)
!282 = !DILocation(line: 79, column: 33, scope: !272)
!283 = !DILocation(line: 79, column: 5, scope: !272)
!284 = !DILocation(line: 80, column: 43, scope: !272)
!285 = !DILocation(line: 80, column: 46, scope: !272)
!286 = !DILocation(line: 80, column: 52, scope: !272)
!287 = !DILocation(line: 80, column: 26, scope: !272)
!288 = !DILocation(line: 80, column: 10, scope: !272)
!289 = !DILocation(line: 81, column: 9, scope: !290)
!290 = distinct !DILexicalBlock(scope: !272, file: !13, line: 81, column: 9)
!291 = !DILocation(line: 81, column: 14, scope: !290)
!292 = !DILocation(line: 81, column: 9, scope: !272)
!293 = !DILocation(line: 82, column: 9, scope: !294)
!294 = distinct !DILexicalBlock(scope: !290, file: !13, line: 81, column: 23)
!295 = !DILocation(line: 86, column: 30, scope: !272)
!296 = !DILocation(line: 86, column: 36, scope: !272)
!297 = !DILocation(line: 86, column: 43, scope: !272)
!298 = !DILocation(line: 86, column: 5, scope: !272)
!299 = !DILocation(line: 87, column: 27, scope: !272)
!300 = !DILocation(line: 87, column: 33, scope: !272)
!301 = !DILocation(line: 87, column: 5, scope: !272)
!302 = !DILocation(line: 92, column: 1, scope: !272)
!303 = distinct !DISubprogram(name: "release", scope: !46, file: !46, line: 36, type: !213, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !98)
!304 = !DILocalVariable(name: "tid", arg: 1, scope: !303, file: !46, line: 36, type: !58)
!305 = !DILocation(line: 36, column: 19, scope: !303)
!306 = !DILocation(line: 38, column: 35, scope: !303)
!307 = !DILocation(line: 38, column: 29, scope: !303)
!308 = !DILocation(line: 38, column: 5, scope: !303)
!309 = !DILocation(line: 39, column: 1, scope: !303)
!310 = distinct !DISubprogram(name: "hemlock_release", scope: !13, file: !13, line: 101, type: !273, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!311 = !DILocalVariable(name: "l", arg: 1, scope: !310, file: !13, line: 101, type: !240)
!312 = !DILocation(line: 101, column: 28, scope: !310)
!313 = !DILocalVariable(name: "node", arg: 2, scope: !310, file: !13, line: 101, type: !11)
!314 = !DILocation(line: 101, column: 43, scope: !310)
!315 = !DILocation(line: 103, column: 30, scope: !316)
!316 = distinct !DILexicalBlock(scope: !310, file: !13, line: 103, column: 9)
!317 = !DILocation(line: 103, column: 33, scope: !316)
!318 = !DILocation(line: 103, column: 9, scope: !316)
!319 = !DILocation(line: 103, column: 42, scope: !316)
!320 = !DILocation(line: 103, column: 39, scope: !316)
!321 = !DILocation(line: 103, column: 47, scope: !316)
!322 = !DILocation(line: 104, column: 33, scope: !316)
!323 = !DILocation(line: 104, column: 36, scope: !316)
!324 = !DILocation(line: 104, column: 42, scope: !316)
!325 = !DILocation(line: 104, column: 9, scope: !316)
!326 = !DILocation(line: 104, column: 57, scope: !316)
!327 = !DILocation(line: 104, column: 54, scope: !316)
!328 = !DILocation(line: 103, column: 9, scope: !310)
!329 = !DILocation(line: 105, column: 9, scope: !330)
!330 = distinct !DILexicalBlock(scope: !316, file: !13, line: 104, column: 63)
!331 = !DILocation(line: 107, column: 27, scope: !310)
!332 = !DILocation(line: 107, column: 33, scope: !310)
!333 = !DILocation(line: 107, column: 40, scope: !310)
!334 = !DILocation(line: 107, column: 5, scope: !310)
!335 = !DILocation(line: 110, column: 30, scope: !310)
!336 = !DILocation(line: 110, column: 36, scope: !310)
!337 = !DILocation(line: 110, column: 5, scope: !310)
!338 = !DILocation(line: 120, column: 1, scope: !310)
!339 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !340, file: !340, line: 326, type: !341, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!340 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!341 = !DISubroutineType(types: !342)
!342 = !{null, !343, !5}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!344 = !DILocalVariable(name: "a", arg: 1, scope: !339, file: !340, line: 326, type: !343)
!345 = !DILocation(line: 326, column: 36, scope: !339)
!346 = !DILocalVariable(name: "v", arg: 2, scope: !339, file: !340, line: 326, type: !5)
!347 = !DILocation(line: 326, column: 45, scope: !339)
!348 = !DILocation(line: 330, column: 32, scope: !339)
!349 = !DILocation(line: 330, column: 44, scope: !339)
!350 = !DILocation(line: 330, column: 47, scope: !339)
!351 = !DILocation(line: 328, column: 5, scope: !339)
!352 = !{i64 402313}
!353 = !DILocation(line: 332, column: 1, scope: !339)
!354 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_acq", scope: !355, file: !355, line: 512, type: !356, scopeLine: 513, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!355 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!356 = !DISubroutineType(types: !357)
!357 = !{!5, !343, !5, !5}
!358 = !DILocalVariable(name: "a", arg: 1, scope: !354, file: !355, line: 512, type: !343)
!359 = !DILocation(line: 512, column: 38, scope: !354)
!360 = !DILocalVariable(name: "e", arg: 2, scope: !354, file: !355, line: 512, type: !5)
!361 = !DILocation(line: 512, column: 47, scope: !354)
!362 = !DILocalVariable(name: "v", arg: 3, scope: !354, file: !355, line: 512, type: !5)
!363 = !DILocation(line: 512, column: 56, scope: !354)
!364 = !DILocalVariable(name: "oldv", scope: !354, file: !355, line: 514, type: !5)
!365 = !DILocation(line: 514, column: 11, scope: !354)
!366 = !DILocalVariable(name: "tmp", scope: !354, file: !355, line: 515, type: !58)
!367 = !DILocation(line: 515, column: 15, scope: !354)
!368 = !DILocation(line: 526, column: 22, scope: !354)
!369 = !DILocation(line: 526, column: 36, scope: !354)
!370 = !DILocation(line: 526, column: 48, scope: !354)
!371 = !DILocation(line: 526, column: 51, scope: !354)
!372 = !DILocation(line: 516, column: 5, scope: !354)
!373 = !{i64 466201, i64 466235, i64 466250, i64 466283, i64 466317, i64 466337, i64 466379, i64 466408}
!374 = !DILocation(line: 528, column: 12, scope: !354)
!375 = !DILocation(line: 528, column: 5, scope: !354)
!376 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !355, file: !355, line: 199, type: !377, scopeLine: 200, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!377 = !DISubroutineType(types: !378)
!378 = !{!5, !343, !5}
!379 = !DILocalVariable(name: "a", arg: 1, scope: !376, file: !355, line: 199, type: !343)
!380 = !DILocation(line: 199, column: 31, scope: !376)
!381 = !DILocalVariable(name: "v", arg: 2, scope: !376, file: !355, line: 199, type: !5)
!382 = !DILocation(line: 199, column: 40, scope: !376)
!383 = !DILocalVariable(name: "oldv", scope: !376, file: !355, line: 201, type: !5)
!384 = !DILocation(line: 201, column: 11, scope: !376)
!385 = !DILocalVariable(name: "tmp", scope: !376, file: !355, line: 202, type: !58)
!386 = !DILocation(line: 202, column: 15, scope: !376)
!387 = !DILocation(line: 210, column: 22, scope: !376)
!388 = !DILocation(line: 210, column: 34, scope: !376)
!389 = !DILocation(line: 210, column: 37, scope: !376)
!390 = !DILocation(line: 203, column: 5, scope: !376)
!391 = !{i64 456629, i64 456663, i64 456678, i64 456711, i64 456754}
!392 = !DILocation(line: 212, column: 12, scope: !376)
!393 = !DILocation(line: 212, column: 5, scope: !376)
!394 = distinct !DISubprogram(name: "vatomicptr_await_eq_acq", scope: !340, file: !340, line: 2028, type: !395, scopeLine: 2029, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!395 = !DISubroutineType(types: !396)
!396 = !{!5, !397, !5}
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 64)
!398 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!399 = !DILocalVariable(name: "a", arg: 1, scope: !394, file: !340, line: 2028, type: !397)
!400 = !DILocation(line: 2028, column: 45, scope: !394)
!401 = !DILocalVariable(name: "v", arg: 2, scope: !394, file: !340, line: 2028, type: !5)
!402 = !DILocation(line: 2028, column: 54, scope: !394)
!403 = !DILocalVariable(name: "val", scope: !394, file: !340, line: 2030, type: !5)
!404 = !DILocation(line: 2030, column: 11, scope: !394)
!405 = !DILocation(line: 2044, column: 21, scope: !394)
!406 = !DILocation(line: 2044, column: 33, scope: !394)
!407 = !DILocation(line: 2044, column: 36, scope: !394)
!408 = !DILocation(line: 2031, column: 5, scope: !394)
!409 = !{i64 446674, i64 446706, i64 446739, i64 446759, i64 446776, i64 446797, i64 446812, i64 446828, i64 446860, i64 446894, i64 446914}
!410 = !DILocation(line: 2046, column: 12, scope: !394)
!411 = !DILocation(line: 2046, column: 5, scope: !394)
!412 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !340, file: !340, line: 198, type: !413, scopeLine: 199, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!413 = !DISubroutineType(types: !414)
!414 = !{!5, !397}
!415 = !DILocalVariable(name: "a", arg: 1, scope: !412, file: !340, line: 198, type: !397)
!416 = !DILocation(line: 198, column: 41, scope: !412)
!417 = !DILocalVariable(name: "val", scope: !412, file: !340, line: 200, type: !5)
!418 = !DILocation(line: 200, column: 11, scope: !412)
!419 = !DILocation(line: 203, column: 32, scope: !412)
!420 = !DILocation(line: 203, column: 35, scope: !412)
!421 = !DILocation(line: 201, column: 5, scope: !412)
!422 = !{i64 398112}
!423 = !DILocation(line: 205, column: 12, scope: !412)
!424 = !DILocation(line: 205, column: 5, scope: !412)
!425 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !355, file: !355, line: 537, type: !356, scopeLine: 538, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!426 = !DILocalVariable(name: "a", arg: 1, scope: !425, file: !355, line: 537, type: !343)
!427 = !DILocation(line: 537, column: 38, scope: !425)
!428 = !DILocalVariable(name: "e", arg: 2, scope: !425, file: !355, line: 537, type: !5)
!429 = !DILocation(line: 537, column: 47, scope: !425)
!430 = !DILocalVariable(name: "v", arg: 3, scope: !425, file: !355, line: 537, type: !5)
!431 = !DILocation(line: 537, column: 56, scope: !425)
!432 = !DILocalVariable(name: "oldv", scope: !425, file: !355, line: 539, type: !5)
!433 = !DILocation(line: 539, column: 11, scope: !425)
!434 = !DILocalVariable(name: "tmp", scope: !425, file: !355, line: 540, type: !58)
!435 = !DILocation(line: 540, column: 15, scope: !425)
!436 = !DILocation(line: 551, column: 22, scope: !425)
!437 = !DILocation(line: 551, column: 36, scope: !425)
!438 = !DILocation(line: 551, column: 48, scope: !425)
!439 = !DILocation(line: 551, column: 51, scope: !425)
!440 = !DILocation(line: 541, column: 5, scope: !425)
!441 = !{i64 466967, i64 467001, i64 467016, i64 467048, i64 467082, i64 467102, i64 467145, i64 467174}
!442 = !DILocation(line: 553, column: 12, scope: !425)
!443 = !DILocation(line: 553, column: 5, scope: !425)
!444 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !340, file: !340, line: 312, type: !341, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!445 = !DILocalVariable(name: "a", arg: 1, scope: !444, file: !340, line: 312, type: !343)
!446 = !DILocation(line: 312, column: 36, scope: !444)
!447 = !DILocalVariable(name: "v", arg: 2, scope: !444, file: !340, line: 312, type: !5)
!448 = !DILocation(line: 312, column: 45, scope: !444)
!449 = !DILocation(line: 316, column: 32, scope: !444)
!450 = !DILocation(line: 316, column: 44, scope: !444)
!451 = !DILocation(line: 316, column: 47, scope: !444)
!452 = !DILocation(line: 314, column: 5, scope: !444)
!453 = !{i64 401842}
!454 = !DILocation(line: 318, column: 1, scope: !444)
!455 = distinct !DISubprogram(name: "vatomicptr_await_eq_rlx", scope: !340, file: !340, line: 2116, type: !395, scopeLine: 2117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!456 = !DILocalVariable(name: "a", arg: 1, scope: !455, file: !340, line: 2116, type: !397)
!457 = !DILocation(line: 2116, column: 45, scope: !455)
!458 = !DILocalVariable(name: "v", arg: 2, scope: !455, file: !340, line: 2116, type: !5)
!459 = !DILocation(line: 2116, column: 54, scope: !455)
!460 = !DILocalVariable(name: "val", scope: !455, file: !340, line: 2118, type: !5)
!461 = !DILocation(line: 2118, column: 11, scope: !455)
!462 = !DILocation(line: 2132, column: 21, scope: !455)
!463 = !DILocation(line: 2132, column: 33, scope: !455)
!464 = !DILocation(line: 2132, column: 36, scope: !455)
!465 = !DILocation(line: 2119, column: 5, scope: !455)
!466 = !{i64 448952, i64 448983, i64 449016, i64 449036, i64 449053, i64 449074, i64 449089, i64 449105, i64 449136, i64 449170, i64 449190}
!467 = !DILocation(line: 2134, column: 12, scope: !455)
!468 = !DILocation(line: 2134, column: 5, scope: !455)
