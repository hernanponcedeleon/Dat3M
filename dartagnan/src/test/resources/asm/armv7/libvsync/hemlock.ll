; ModuleID = '/opt/libvsync/test/spinlock/hemlock.c'
source_filename = "/opt/libvsync/test/spinlock/hemlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.hemlock_s = type { %struct.vatomicptr_s, [124 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.hem_node_s = type { %struct.vatomicptr_s, [124 x i8] }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !56
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !23
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !30
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !35
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (4 + 1 + 0)\00", align 1, !dbg !39
@lock = dso_local global %struct.hemlock_s { %struct.vatomicptr_s zeroinitializer, [124 x i8] undef }, align 128, !dbg !44
@nodes = dso_local global [4 x %struct.hem_node_s] zeroinitializer, align 128, !dbg !51

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !71 {
  ret void, !dbg !74
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !75 {
  ret void, !dbg !76
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !77 {
  ret void, !dbg !78
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !79 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !80
  %2 = add i32 %1, 1, !dbg !80
  store i32 %2, ptr @g_cs_x, align 4, !dbg !80
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !81
  %4 = add i32 %3, 1, !dbg !81
  store i32 %4, ptr @g_cs_y, align 4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !83 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !84
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !84
  %3 = icmp eq i32 %1, %2, !dbg !84
  br i1 %3, label %4, label %5, !dbg !87

4:                                                ; preds = %0
  br label %6, !dbg !87

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !84
  unreachable, !dbg !84

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !88
  %8 = icmp eq i32 %7, 5, !dbg !88
  br i1 %8, label %9, label %10, !dbg !91

9:                                                ; preds = %6
  br label %11, !dbg !91

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !88
  unreachable, !dbg !88

11:                                               ; preds = %9
  ret void, !dbg !92
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !93 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !98, !DIExpression(), !103)
  call void @init(), !dbg !104
    #dbg_declare(ptr %3, !105, !DIExpression(), !107)
  store i32 0, ptr %3, align 4, !dbg !107
  br label %5, !dbg !108

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !109
  %7 = icmp ult i32 %6, 4, !dbg !111
  br i1 %7, label %8, label %17, !dbg !112

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !113
  %10 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %9, !dbg !115
  %11 = load i32, ptr %3, align 4, !dbg !116
  %12 = inttoptr i32 %11 to ptr, !dbg !117
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !118
  br label %14, !dbg !119

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !120
  %16 = add i32 %15, 1, !dbg !120
  store i32 %16, ptr %3, align 4, !dbg !120
  br label %5, !dbg !121, !llvm.loop !122

17:                                               ; preds = %5
  call void @post(), !dbg !125
    #dbg_declare(ptr %4, !126, !DIExpression(), !128)
  store i32 0, ptr %4, align 4, !dbg !128
  br label %18, !dbg !129

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !130
  %20 = icmp ult i32 %19, 4, !dbg !132
  br i1 %20, label %21, label %29, !dbg !133

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !134
  %23 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %22, !dbg !136
  %24 = load i32, ptr %23, align 4, !dbg !136
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !137
  br label %26, !dbg !138

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !139
  %28 = add i32 %27, 1, !dbg !139
  store i32 %28, ptr %4, align 4, !dbg !139
  br label %18, !dbg !140, !llvm.loop !141

29:                                               ; preds = %18
  call void @check(), !dbg !143
  call void @fini(), !dbg !144
  ret i32 0, !dbg !145
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !146 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !149, !DIExpression(), !150)
    #dbg_declare(ptr %3, !151, !DIExpression(), !152)
  %7 = load ptr, ptr %2, align 4, !dbg !153
  %8 = ptrtoint ptr %7 to i32, !dbg !154
  store i32 %8, ptr %3, align 4, !dbg !152
    #dbg_declare(ptr %4, !155, !DIExpression(), !157)
  store i32 0, ptr %4, align 4, !dbg !157
  br label %9, !dbg !158

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !159
  %11 = icmp eq i32 %10, 0, !dbg !161
  br i1 %11, label %21, label %12, !dbg !162

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !163
  %14 = icmp eq i32 %13, 1, !dbg !163
  br i1 %14, label %15, label %19, !dbg !163

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !163
  %17 = add i32 %16, 1, !dbg !163
  %18 = icmp ult i32 %17, 2, !dbg !163
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !164
  br label %21, !dbg !162

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !165

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !166, !DIExpression(), !169)
  store i32 0, ptr %5, align 4, !dbg !169
  br label %24, !dbg !170

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !171
  %26 = icmp eq i32 %25, 0, !dbg !173
  br i1 %26, label %36, label %27, !dbg !174

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !175
  %29 = icmp eq i32 %28, 1, !dbg !175
  br i1 %29, label %30, label %34, !dbg !175

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !175
  %32 = add i32 %31, 1, !dbg !175
  %33 = icmp ult i32 %32, 1, !dbg !175
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !176
  br label %36, !dbg !174

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !177

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !178
  call void @acquire(i32 noundef %39), !dbg !180
  call void @cs(), !dbg !181
  br label %40, !dbg !182

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !183
  %42 = add nsw i32 %41, 1, !dbg !183
  store i32 %42, ptr %5, align 4, !dbg !183
  br label %24, !dbg !184, !llvm.loop !185

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !187, !DIExpression(), !189)
  store i32 0, ptr %6, align 4, !dbg !189
  br label %44, !dbg !190

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !191
  %46 = icmp eq i32 %45, 0, !dbg !193
  br i1 %46, label %56, label %47, !dbg !194

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !195
  %49 = icmp eq i32 %48, 1, !dbg !195
  br i1 %49, label %50, label %54, !dbg !195

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !195
  %52 = add i32 %51, 1, !dbg !195
  %53 = icmp ult i32 %52, 1, !dbg !195
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !196
  br label %56, !dbg !194

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !197

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !198
  call void @release(i32 noundef %59), !dbg !200
  br label %60, !dbg !201

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !202
  %62 = add nsw i32 %61, 1, !dbg !202
  store i32 %62, ptr %6, align 4, !dbg !202
  br label %44, !dbg !203, !llvm.loop !204

63:                                               ; preds = %56
  br label %64, !dbg !206

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !207
  %66 = add nsw i32 %65, 1, !dbg !207
  store i32 %66, ptr %4, align 4, !dbg !207
  br label %9, !dbg !208, !llvm.loop !209

67:                                               ; preds = %21
  ret ptr null, !dbg !211
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !212 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !215, !DIExpression(), !216)
  %4 = load i32, ptr %2, align 4, !dbg !217
  %5 = icmp eq i32 %4, 3, !dbg !219
  br i1 %5, label %6, label %14, !dbg !220

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !221, !DIExpression(), !225)
  %7 = load i32, ptr %2, align 4, !dbg !226
  %8 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %7, !dbg !227
  %9 = call i32 @hemlock_tryacquire(ptr noundef @lock, ptr noundef %8), !dbg !228
  %10 = icmp ne i32 %9, 0, !dbg !228
  %11 = zext i1 %10 to i8, !dbg !225
  store i8 %11, ptr %3, align 1, !dbg !225
  %12 = load i8, ptr %3, align 1, !dbg !229
  %13 = trunc i8 %12 to i1, !dbg !229
  call void @verification_assume(i1 noundef zeroext %13), !dbg !230
  br label %17, !dbg !231

14:                                               ; preds = %1
  %15 = load i32, ptr %2, align 4, !dbg !232
  %16 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %15, !dbg !234
  call void @hemlock_acquire(ptr noundef @lock, ptr noundef %16), !dbg !235
  br label %17

17:                                               ; preds = %14, %6
  ret void, !dbg !236
}

; Function Attrs: noinline nounwind optnone
define internal i32 @hemlock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !237 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !241, !DIExpression(), !242)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !243, !DIExpression(), !244)
    #dbg_declare(ptr %5, !245, !DIExpression(), !246)
  store ptr null, ptr %5, align 4, !dbg !246
  %6 = load ptr, ptr %4, align 4, !dbg !247
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !248
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !249
  %8 = load ptr, ptr %3, align 4, !dbg !250
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !251
  %10 = load ptr, ptr %4, align 4, !dbg !252
  %11 = call ptr @vatomicptr_cmpxchg_acq(ptr noundef %9, ptr noundef null, ptr noundef %10), !dbg !253
  store ptr %11, ptr %5, align 4, !dbg !254
  %12 = load ptr, ptr %5, align 4, !dbg !255
  %13 = icmp eq ptr %12, null, !dbg !256
  %14 = zext i1 %13 to i32, !dbg !256
  ret i32 %14, !dbg !257
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !258 {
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

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !272 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !275, !DIExpression(), !276)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !277, !DIExpression(), !278)
    #dbg_declare(ptr %5, !279, !DIExpression(), !280)
  store ptr null, ptr %5, align 4, !dbg !280
  %6 = load ptr, ptr %4, align 4, !dbg !281
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !282
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !283
  %8 = load ptr, ptr %3, align 4, !dbg !284
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !285
  %10 = load ptr, ptr %4, align 4, !dbg !286
  %11 = call ptr @vatomicptr_xchg(ptr noundef %9, ptr noundef %10), !dbg !287
  store ptr %11, ptr %5, align 4, !dbg !288
  %12 = load ptr, ptr %5, align 4, !dbg !289
  %13 = icmp eq ptr %12, null, !dbg !291
  br i1 %13, label %14, label %15, !dbg !292

14:                                               ; preds = %2
  br label %22, !dbg !293

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 4, !dbg !295
  %17 = getelementptr inbounds %struct.hem_node_s, ptr %16, i32 0, i32 0, !dbg !296
  %18 = load ptr, ptr %3, align 4, !dbg !297
  %19 = call ptr @vatomicptr_await_eq_acq(ptr noundef %17, ptr noundef %18), !dbg !298
  %20 = load ptr, ptr %5, align 4, !dbg !299
  %21 = getelementptr inbounds %struct.hem_node_s, ptr %20, i32 0, i32 0, !dbg !300
  call void @vatomicptr_write_rlx(ptr noundef %21, ptr noundef null), !dbg !301
  br label %22, !dbg !302

22:                                               ; preds = %15, %14
  ret void, !dbg !302
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !303 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !304, !DIExpression(), !305)
  %3 = load i32, ptr %2, align 4, !dbg !306
  %4 = getelementptr inbounds [4 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %3, !dbg !307
  call void @hemlock_release(ptr noundef @lock, ptr noundef %4), !dbg !308
  ret void, !dbg !309
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !310 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !311, !DIExpression(), !312)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !313, !DIExpression(), !314)
  %5 = load ptr, ptr %3, align 4, !dbg !315
  %6 = getelementptr inbounds %struct.hemlock_s, ptr %5, i32 0, i32 0, !dbg !317
  %7 = call ptr @vatomicptr_read_rlx(ptr noundef %6), !dbg !318
  %8 = load ptr, ptr %4, align 4, !dbg !319
  %9 = icmp eq ptr %7, %8, !dbg !320
  br i1 %9, label %10, label %18, !dbg !321

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !322
  %12 = getelementptr inbounds %struct.hemlock_s, ptr %11, i32 0, i32 0, !dbg !323
  %13 = load ptr, ptr %4, align 4, !dbg !324
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !325
  %15 = load ptr, ptr %4, align 4, !dbg !326
  %16 = icmp eq ptr %14, %15, !dbg !327
  br i1 %16, label %17, label %18, !dbg !328

17:                                               ; preds = %10
  br label %25, !dbg !329

18:                                               ; preds = %10, %2
  %19 = load ptr, ptr %4, align 4, !dbg !331
  %20 = getelementptr inbounds %struct.hem_node_s, ptr %19, i32 0, i32 0, !dbg !332
  %21 = load ptr, ptr %3, align 4, !dbg !333
  call void @vatomicptr_write_rel(ptr noundef %20, ptr noundef %21), !dbg !334
  %22 = load ptr, ptr %4, align 4, !dbg !335
  %23 = getelementptr inbounds %struct.hem_node_s, ptr %22, i32 0, i32 0, !dbg !336
  %24 = call ptr @vatomicptr_await_eq_rlx(ptr noundef %23, ptr noundef null), !dbg !337
  br label %25, !dbg !338

25:                                               ; preds = %18, %17
  ret void, !dbg !338
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !339 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !344, !DIExpression(), !345)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !346, !DIExpression(), !347)
  %5 = load ptr, ptr %4, align 4, !dbg !348
  %6 = load ptr, ptr %3, align 4, !dbg !349
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !350
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !351, !srcloc !352
  ret void, !dbg !353
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_acq(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !354 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !357, !DIExpression(), !358)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !359, !DIExpression(), !360)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !361, !DIExpression(), !362)
    #dbg_declare(ptr %7, !363, !DIExpression(), !364)
    #dbg_declare(ptr %8, !365, !DIExpression(), !366)
  %9 = load ptr, ptr %6, align 4, !dbg !367
  %10 = load ptr, ptr %5, align 4, !dbg !368
  %11 = load ptr, ptr %4, align 4, !dbg !369
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !370
  %13 = call { ptr, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !371, !srcloc !372
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !371
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !371
  store ptr %14, ptr %7, align 4, !dbg !371
  store i32 %15, ptr %8, align 4, !dbg !371
  %16 = load ptr, ptr %7, align 4, !dbg !373
  ret ptr %16, !dbg !374
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !375 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !378, !DIExpression(), !379)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !380, !DIExpression(), !381)
    #dbg_declare(ptr %5, !382, !DIExpression(), !383)
    #dbg_declare(ptr %6, !384, !DIExpression(), !385)
  %7 = load ptr, ptr %4, align 4, !dbg !386
  %8 = load ptr, ptr %3, align 4, !dbg !387
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !388
  %10 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0Admb ish \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !389, !srcloc !390
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !389
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !389
  store ptr %11, ptr %5, align 4, !dbg !389
  store i32 %12, ptr %6, align 4, !dbg !389
  %13 = load ptr, ptr %5, align 4, !dbg !391
  ret ptr %13, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !393 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !399, !DIExpression(), !400)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !401, !DIExpression(), !402)
    #dbg_declare(ptr %5, !403, !DIExpression(), !404)
  %7 = load ptr, ptr %4, align 4, !dbg !405
  store ptr %7, ptr %5, align 4, !dbg !404
    #dbg_declare(ptr %6, !406, !DIExpression(), !407)
  store ptr null, ptr %6, align 4, !dbg !407
  br label %8, !dbg !408

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !408
  %10 = call ptr @vatomicptr_read_acq(ptr noundef %9), !dbg !408
  store ptr %10, ptr %6, align 4, !dbg !408
  %11 = load ptr, ptr %4, align 4, !dbg !408
  %12 = icmp ne ptr %10, %11, !dbg !408
  br i1 %12, label %13, label %15, !dbg !408

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !409, !srcloc !411
  %14 = load ptr, ptr %6, align 4, !dbg !412
  store ptr %14, ptr %5, align 4, !dbg !413
  br label %8, !dbg !408, !llvm.loop !414

15:                                               ; preds = %8
  %16 = load ptr, ptr %5, align 4, !dbg !416
  ret ptr %16, !dbg !417
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !418 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !421, !DIExpression(), !422)
    #dbg_declare(ptr %3, !423, !DIExpression(), !424)
  %4 = load ptr, ptr %2, align 4, !dbg !425
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !426
  %6 = call ptr asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !427, !srcloc !428
  store ptr %6, ptr %3, align 4, !dbg !427
  %7 = load ptr, ptr %3, align 4, !dbg !429
  ret ptr %7, !dbg !430
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !431 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !432, !DIExpression(), !433)
    #dbg_declare(ptr %3, !434, !DIExpression(), !435)
  %4 = load ptr, ptr %2, align 4, !dbg !436
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !437
  %6 = call ptr asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !438, !srcloc !439
  store ptr %6, ptr %3, align 4, !dbg !438
  %7 = load ptr, ptr %3, align 4, !dbg !440
  ret ptr %7, !dbg !441
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !442 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !443, !DIExpression(), !444)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !445, !DIExpression(), !446)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !447, !DIExpression(), !448)
    #dbg_declare(ptr %7, !449, !DIExpression(), !450)
    #dbg_declare(ptr %8, !451, !DIExpression(), !452)
  %9 = load ptr, ptr %6, align 4, !dbg !453
  %10 = load ptr, ptr %5, align 4, !dbg !454
  %11 = load ptr, ptr %4, align 4, !dbg !455
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !456
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !457, !srcloc !458
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !457
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !457
  store ptr %14, ptr %7, align 4, !dbg !457
  store i32 %15, ptr %8, align 4, !dbg !457
  %16 = load ptr, ptr %7, align 4, !dbg !459
  ret ptr %16, !dbg !460
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !461 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !462, !DIExpression(), !463)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !464, !DIExpression(), !465)
  %5 = load ptr, ptr %4, align 4, !dbg !466
  %6 = load ptr, ptr %3, align 4, !dbg !467
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !468
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !469, !srcloc !470
  ret void, !dbg !471
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !472 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !473, !DIExpression(), !474)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !475, !DIExpression(), !476)
    #dbg_declare(ptr %5, !477, !DIExpression(), !478)
  %7 = load ptr, ptr %4, align 4, !dbg !479
  store ptr %7, ptr %5, align 4, !dbg !478
    #dbg_declare(ptr %6, !480, !DIExpression(), !481)
  store ptr null, ptr %6, align 4, !dbg !481
  br label %8, !dbg !482

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !482
  %10 = call ptr @vatomicptr_read_rlx(ptr noundef %9), !dbg !482
  store ptr %10, ptr %6, align 4, !dbg !482
  %11 = load ptr, ptr %4, align 4, !dbg !482
  %12 = icmp ne ptr %10, %11, !dbg !482
  br i1 %12, label %13, label %15, !dbg !482

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !483, !srcloc !485
  %14 = load ptr, ptr %6, align 4, !dbg !486
  store ptr %14, ptr %5, align 4, !dbg !487
  br label %8, !dbg !482, !llvm.loop !488

15:                                               ; preds = %8
  %16 = load ptr, ptr %5, align 4, !dbg !490
  ret ptr %16, !dbg !491
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!63, !64, !65, !66, !67, !68, !69}
!llvm.ident = !{!70}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !25, line: 105, type: !58, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !22, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/hemlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "c89016400c50221a4dd9351a01fab5ae")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "hem_node_t", file: !13, line: 27, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/hemlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "356b911799ac43b020ee5905cae8d263")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hem_node_s", file: !13, line: 25, size: 1024, align: 1024, elements: !15)
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !14, file: !13, line: 26, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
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
!50 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !48, file: !13, line: 31, baseType: !17, size: 32, align: 32)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !46, line: 18, type: !53, isLocal: false, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 4096, align: 1024, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 4)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !25, line: 106, type: !58, isLocal: true, isDefinition: true)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !59)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !60, line: 26, baseType: !61)
!60 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !62, line: 42, baseType: !10)
!62 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!63 = !{i32 7, !"Dwarf Version", i32 5}
!64 = !{i32 2, !"Debug Info Version", i32 3}
!65 = !{i32 1, !"wchar_size", i32 4}
!66 = !{i32 1, !"min_enum_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"frame-pointer", i32 2}
!70 = !{!"Debian clang version 19.1.7 (3+b1)"}
!71 = distinct !DISubprogram(name: "init", scope: !25, file: !25, line: 73, type: !72, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{null}
!74 = !DILocation(line: 75, column: 1, scope: !71)
!75 = distinct !DISubprogram(name: "post", scope: !25, file: !25, line: 82, type: !72, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 84, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "fini", scope: !25, file: !25, line: 91, type: !72, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 93, column: 1, scope: !77)
!79 = distinct !DISubprogram(name: "cs", scope: !25, file: !25, line: 109, type: !72, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DILocation(line: 111, column: 11, scope: !79)
!81 = !DILocation(line: 112, column: 11, scope: !79)
!82 = !DILocation(line: 113, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "check", scope: !25, file: !25, line: 115, type: !72, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 117, column: 5, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !25, line: 117, column: 5)
!86 = distinct !DILexicalBlock(scope: !83, file: !25, line: 117, column: 5)
!87 = !DILocation(line: 117, column: 5, scope: !86)
!88 = !DILocation(line: 118, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !25, line: 118, column: 5)
!90 = distinct !DILexicalBlock(scope: !83, file: !25, line: 118, column: 5)
!91 = !DILocation(line: 118, column: 5, scope: !90)
!92 = !DILocation(line: 119, column: 1, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !25, file: !25, line: 145, type: !94, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!94 = !DISubroutineType(types: !95)
!95 = !{!96}
!96 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !93, file: !25, line: 147, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 128, elements: !54)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !DILocation(line: 147, column: 15, scope: !93)
!104 = !DILocation(line: 154, column: 5, scope: !93)
!105 = !DILocalVariable(name: "i", scope: !106, file: !25, line: 156, type: !6)
!106 = distinct !DILexicalBlock(scope: !93, file: !25, line: 156, column: 5)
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
!125 = !DILocation(line: 160, column: 5, scope: !93)
!126 = !DILocalVariable(name: "i", scope: !127, file: !25, line: 162, type: !6)
!127 = distinct !DILexicalBlock(scope: !93, file: !25, line: 162, column: 5)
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
!143 = !DILocation(line: 171, column: 5, scope: !93)
!144 = !DILocation(line: 172, column: 5, scope: !93)
!145 = !DILocation(line: 174, column: 5, scope: !93)
!146 = distinct !DISubprogram(name: "run", scope: !25, file: !25, line: 123, type: !147, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!147 = !DISubroutineType(types: !148)
!148 = !{!5, !5}
!149 = !DILocalVariable(name: "arg", arg: 1, scope: !146, file: !25, line: 123, type: !5)
!150 = !DILocation(line: 123, column: 11, scope: !146)
!151 = !DILocalVariable(name: "tid", scope: !146, file: !25, line: 125, type: !58)
!152 = !DILocation(line: 125, column: 15, scope: !146)
!153 = !DILocation(line: 125, column: 33, scope: !146)
!154 = !DILocation(line: 125, column: 21, scope: !146)
!155 = !DILocalVariable(name: "i", scope: !156, file: !25, line: 129, type: !96)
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
!166 = !DILocalVariable(name: "j", scope: !167, file: !25, line: 133, type: !96)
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
!187 = !DILocalVariable(name: "j", scope: !188, file: !25, line: 137, type: !96)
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
!212 = distinct !DISubprogram(name: "acquire", scope: !46, file: !46, line: 21, type: !213, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!237 = distinct !DISubprogram(name: "hemlock_tryacquire", scope: !13, file: !13, line: 59, type: !238, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!238 = !DISubroutineType(types: !239)
!239 = !{!96, !240, !11}
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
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
!258 = distinct !DISubprogram(name: "verification_assume", scope: !259, file: !259, line: 123, type: !260, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!272 = distinct !DISubprogram(name: "hemlock_acquire", scope: !13, file: !13, line: 75, type: !273, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!303 = distinct !DISubprogram(name: "release", scope: !46, file: !46, line: 36, type: !213, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!304 = !DILocalVariable(name: "tid", arg: 1, scope: !303, file: !46, line: 36, type: !58)
!305 = !DILocation(line: 36, column: 19, scope: !303)
!306 = !DILocation(line: 38, column: 35, scope: !303)
!307 = !DILocation(line: 38, column: 29, scope: !303)
!308 = !DILocation(line: 38, column: 5, scope: !303)
!309 = !DILocation(line: 39, column: 1, scope: !303)
!310 = distinct !DISubprogram(name: "hemlock_release", scope: !13, file: !13, line: 101, type: !273, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!339 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !340, file: !340, line: 322, type: !341, scopeLine: 323, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!340 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!341 = !DISubroutineType(types: !342)
!342 = !{null, !343, !5}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!344 = !DILocalVariable(name: "a", arg: 1, scope: !339, file: !340, line: 322, type: !343)
!345 = !DILocation(line: 322, column: 36, scope: !339)
!346 = !DILocalVariable(name: "v", arg: 2, scope: !339, file: !340, line: 322, type: !5)
!347 = !DILocation(line: 322, column: 45, scope: !339)
!348 = !DILocation(line: 329, column: 19, scope: !339)
!349 = !DILocation(line: 329, column: 31, scope: !339)
!350 = !DILocation(line: 329, column: 34, scope: !339)
!351 = !DILocation(line: 324, column: 5, scope: !339)
!352 = !{i64 400328, i64 400343, i64 400370}
!353 = !DILocation(line: 331, column: 1, scope: !339)
!354 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_acq", scope: !340, file: !340, line: 831, type: !355, scopeLine: 832, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!355 = !DISubroutineType(types: !356)
!356 = !{!5, !343, !5, !5}
!357 = !DILocalVariable(name: "a", arg: 1, scope: !354, file: !340, line: 831, type: !343)
!358 = !DILocation(line: 831, column: 38, scope: !354)
!359 = !DILocalVariable(name: "e", arg: 2, scope: !354, file: !340, line: 831, type: !5)
!360 = !DILocation(line: 831, column: 47, scope: !354)
!361 = !DILocalVariable(name: "v", arg: 3, scope: !354, file: !340, line: 831, type: !5)
!362 = !DILocation(line: 831, column: 56, scope: !354)
!363 = !DILocalVariable(name: "old", scope: !354, file: !340, line: 833, type: !5)
!364 = !DILocation(line: 833, column: 11, scope: !354)
!365 = !DILocalVariable(name: "tmp", scope: !354, file: !340, line: 834, type: !58)
!366 = !DILocation(line: 834, column: 15, scope: !354)
!367 = !DILocation(line: 847, column: 22, scope: !354)
!368 = !DILocation(line: 847, column: 37, scope: !354)
!369 = !DILocation(line: 847, column: 49, scope: !354)
!370 = !DILocation(line: 847, column: 52, scope: !354)
!371 = !DILocation(line: 835, column: 5, scope: !354)
!372 = !{i64 415002, i64 415017, i64 415032, i64 415064, i64 415097, i64 415116, i64 415156, i64 415184, i64 415203, i64 415218}
!373 = !DILocation(line: 849, column: 12, scope: !354)
!374 = !DILocation(line: 849, column: 5, scope: !354)
!375 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !340, file: !340, line: 504, type: !376, scopeLine: 505, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!376 = !DISubroutineType(types: !377)
!377 = !{!5, !343, !5}
!378 = !DILocalVariable(name: "a", arg: 1, scope: !375, file: !340, line: 504, type: !343)
!379 = !DILocation(line: 504, column: 31, scope: !375)
!380 = !DILocalVariable(name: "v", arg: 2, scope: !375, file: !340, line: 504, type: !5)
!381 = !DILocation(line: 504, column: 40, scope: !375)
!382 = !DILocalVariable(name: "old", scope: !375, file: !340, line: 506, type: !5)
!383 = !DILocation(line: 506, column: 11, scope: !375)
!384 = !DILocalVariable(name: "tmp", scope: !375, file: !340, line: 507, type: !58)
!385 = !DILocation(line: 507, column: 15, scope: !375)
!386 = !DILocation(line: 517, column: 22, scope: !375)
!387 = !DILocation(line: 517, column: 34, scope: !375)
!388 = !DILocation(line: 517, column: 37, scope: !375)
!389 = !DILocation(line: 508, column: 5, scope: !375)
!390 = !{i64 405567, i64 405589, i64 405604, i64 405636, i64 405676, i64 405704, i64 405723}
!391 = !DILocation(line: 519, column: 12, scope: !375)
!392 = !DILocation(line: 519, column: 5, scope: !375)
!393 = distinct !DISubprogram(name: "vatomicptr_await_eq_acq", scope: !394, file: !394, line: 4492, type: !395, scopeLine: 4493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!394 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!395 = !DISubroutineType(types: !396)
!396 = !{!5, !397, !5}
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 32)
!398 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!399 = !DILocalVariable(name: "a", arg: 1, scope: !393, file: !394, line: 4492, type: !397)
!400 = !DILocation(line: 4492, column: 45, scope: !393)
!401 = !DILocalVariable(name: "c", arg: 2, scope: !393, file: !394, line: 4492, type: !5)
!402 = !DILocation(line: 4492, column: 54, scope: !393)
!403 = !DILocalVariable(name: "ret", scope: !393, file: !394, line: 4494, type: !5)
!404 = !DILocation(line: 4494, column: 11, scope: !393)
!405 = !DILocation(line: 4494, column: 17, scope: !393)
!406 = !DILocalVariable(name: "o", scope: !393, file: !394, line: 4495, type: !5)
!407 = !DILocation(line: 4495, column: 11, scope: !393)
!408 = !DILocation(line: 4496, column: 5, scope: !393)
!409 = !DILocation(line: 4497, column: 9, scope: !410)
!410 = distinct !DILexicalBlock(scope: !393, file: !394, line: 4496, column: 53)
!411 = !{i64 2148173080}
!412 = !DILocation(line: 4498, column: 15, scope: !410)
!413 = !DILocation(line: 4498, column: 13, scope: !410)
!414 = distinct !{!414, !408, !415, !124}
!415 = !DILocation(line: 4499, column: 5, scope: !393)
!416 = !DILocation(line: 4500, column: 12, scope: !393)
!417 = !DILocation(line: 4500, column: 5, scope: !393)
!418 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !340, file: !340, line: 201, type: !419, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!419 = !DISubroutineType(types: !420)
!420 = !{!5, !397}
!421 = !DILocalVariable(name: "a", arg: 1, scope: !418, file: !340, line: 201, type: !397)
!422 = !DILocation(line: 201, column: 41, scope: !418)
!423 = !DILocalVariable(name: "val", scope: !418, file: !340, line: 203, type: !5)
!424 = !DILocation(line: 203, column: 11, scope: !418)
!425 = !DILocation(line: 208, column: 19, scope: !418)
!426 = !DILocation(line: 208, column: 22, scope: !418)
!427 = !DILocation(line: 204, column: 5, scope: !418)
!428 = !{i64 397011, i64 397040}
!429 = !DILocation(line: 210, column: 12, scope: !418)
!430 = !DILocation(line: 210, column: 5, scope: !418)
!431 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !340, file: !340, line: 219, type: !419, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!432 = !DILocalVariable(name: "a", arg: 1, scope: !431, file: !340, line: 219, type: !397)
!433 = !DILocation(line: 219, column: 41, scope: !431)
!434 = !DILocalVariable(name: "val", scope: !431, file: !340, line: 221, type: !5)
!435 = !DILocation(line: 221, column: 11, scope: !431)
!436 = !DILocation(line: 226, column: 19, scope: !431)
!437 = !DILocation(line: 226, column: 22, scope: !431)
!438 = !DILocation(line: 222, column: 5, scope: !431)
!439 = !{i64 397502, i64 397531}
!440 = !DILocation(line: 228, column: 12, scope: !431)
!441 = !DILocation(line: 228, column: 5, scope: !431)
!442 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !340, file: !340, line: 858, type: !355, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!443 = !DILocalVariable(name: "a", arg: 1, scope: !442, file: !340, line: 858, type: !343)
!444 = !DILocation(line: 858, column: 38, scope: !442)
!445 = !DILocalVariable(name: "e", arg: 2, scope: !442, file: !340, line: 858, type: !5)
!446 = !DILocation(line: 858, column: 47, scope: !442)
!447 = !DILocalVariable(name: "v", arg: 3, scope: !442, file: !340, line: 858, type: !5)
!448 = !DILocation(line: 858, column: 56, scope: !442)
!449 = !DILocalVariable(name: "old", scope: !442, file: !340, line: 860, type: !5)
!450 = !DILocation(line: 860, column: 11, scope: !442)
!451 = !DILocalVariable(name: "tmp", scope: !442, file: !340, line: 861, type: !58)
!452 = !DILocation(line: 861, column: 15, scope: !442)
!453 = !DILocation(line: 874, column: 22, scope: !442)
!454 = !DILocation(line: 874, column: 37, scope: !442)
!455 = !DILocation(line: 874, column: 49, scope: !442)
!456 = !DILocation(line: 874, column: 52, scope: !442)
!457 = !DILocation(line: 862, column: 5, scope: !442)
!458 = !{i64 415781, i64 415803, i64 415818, i64 415850, i64 415883, i64 415902, i64 415942, i64 415970, i64 415989, i64 416004}
!459 = !DILocation(line: 876, column: 12, scope: !442)
!460 = !DILocation(line: 876, column: 5, scope: !442)
!461 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !340, file: !340, line: 305, type: !341, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!462 = !DILocalVariable(name: "a", arg: 1, scope: !461, file: !340, line: 305, type: !343)
!463 = !DILocation(line: 305, column: 36, scope: !461)
!464 = !DILocalVariable(name: "v", arg: 2, scope: !461, file: !340, line: 305, type: !5)
!465 = !DILocation(line: 305, column: 45, scope: !461)
!466 = !DILocation(line: 312, column: 19, scope: !461)
!467 = !DILocation(line: 312, column: 31, scope: !461)
!468 = !DILocation(line: 312, column: 34, scope: !461)
!469 = !DILocation(line: 307, column: 5, scope: !461)
!470 = !{i64 399852, i64 399874, i64 399901}
!471 = !DILocation(line: 314, column: 1, scope: !461)
!472 = distinct !DISubprogram(name: "vatomicptr_await_eq_rlx", scope: !394, file: !394, line: 4509, type: !395, scopeLine: 4510, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!473 = !DILocalVariable(name: "a", arg: 1, scope: !472, file: !394, line: 4509, type: !397)
!474 = !DILocation(line: 4509, column: 45, scope: !472)
!475 = !DILocalVariable(name: "c", arg: 2, scope: !472, file: !394, line: 4509, type: !5)
!476 = !DILocation(line: 4509, column: 54, scope: !472)
!477 = !DILocalVariable(name: "ret", scope: !472, file: !394, line: 4511, type: !5)
!478 = !DILocation(line: 4511, column: 11, scope: !472)
!479 = !DILocation(line: 4511, column: 17, scope: !472)
!480 = !DILocalVariable(name: "o", scope: !472, file: !394, line: 4512, type: !5)
!481 = !DILocation(line: 4512, column: 11, scope: !472)
!482 = !DILocation(line: 4513, column: 5, scope: !472)
!483 = !DILocation(line: 4514, column: 9, scope: !484)
!484 = distinct !DILexicalBlock(scope: !472, file: !394, line: 4513, column: 53)
!485 = !{i64 2148173177}
!486 = !DILocation(line: 4515, column: 15, scope: !484)
!487 = !DILocation(line: 4515, column: 13, scope: !484)
!488 = distinct !{!488, !482, !489, !124}
!489 = !DILocation(line: 4516, column: 5, scope: !472)
!490 = !DILocation(line: 4517, column: 12, scope: !472)
!491 = !DILocation(line: 4517, column: 5, scope: !472)
