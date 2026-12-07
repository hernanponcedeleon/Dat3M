; ModuleID = '/opt/libvsync/test/spinlock/ttaslock.c'
source_filename = "/opt/libvsync/test/spinlock/ttaslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ttaslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !34
@lock = dso_local global %struct.ttaslock_s zeroinitializer, align 4, !dbg !39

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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !75
  unreachable, !dbg !75

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !79
  %8 = icmp eq i32 %7, 3, !dbg !79
  br i1 %8, label %9, label %10, !dbg !82

9:                                                ; preds = %6
  br label %11, !dbg !82

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !79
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
  call void @verification_loop_bound(i32 noundef 4), !dbg !97
    #dbg_declare(ptr %3, !98, !DIExpression(), !100)
  store i64 0, ptr %3, align 8, !dbg !100
  br label %5, !dbg !101

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !102
  %7 = icmp ult i64 %6, 3, !dbg !104
  br i1 %7, label %8, label %17, !dbg !105

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !106
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !108
  %11 = load i64, ptr %3, align 8, !dbg !109
  %12 = inttoptr i64 %11 to ptr, !dbg !110
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !111
  br label %14, !dbg !112

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !113
  %16 = add i64 %15, 1, !dbg !113
  store i64 %16, ptr %3, align 8, !dbg !113
  br label %5, !dbg !114, !llvm.loop !115

17:                                               ; preds = %5
  call void @post(), !dbg !118
  call void @verification_loop_bound(i32 noundef 4), !dbg !119
    #dbg_declare(ptr %4, !120, !DIExpression(), !122)
  store i64 0, ptr %4, align 8, !dbg !122
  br label %18, !dbg !123

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !124
  %20 = icmp ult i64 %19, 3, !dbg !126
  br i1 %20, label %21, label %29, !dbg !127

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !128
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !130
  %24 = load i64, ptr %23, align 8, !dbg !130
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !131
  br label %26, !dbg !132

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !133
  %28 = add i64 %27, 1, !dbg !133
  store i64 %28, ptr %4, align 8, !dbg !133
  br label %18, !dbg !134, !llvm.loop !135

29:                                               ; preds = %18
  call void @check(), !dbg !137
  call void @fini(), !dbg !138
  ret i32 0, !dbg !139
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !140 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !144, !DIExpression(), !145)
  %3 = load i32, ptr %2, align 4, !dbg !146
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !147
  ret void, !dbg !148
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !149 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !152, !DIExpression(), !153)
    #dbg_declare(ptr %3, !154, !DIExpression(), !155)
  %7 = load ptr, ptr %2, align 8, !dbg !156
  %8 = ptrtoint ptr %7 to i64, !dbg !157
  %9 = trunc i64 %8 to i32, !dbg !157
  store i32 %9, ptr %3, align 4, !dbg !155
  call void @verification_loop_bound(i32 noundef 2), !dbg !158
    #dbg_declare(ptr %4, !159, !DIExpression(), !161)
  store i32 0, ptr %4, align 4, !dbg !161
  br label %10, !dbg !162

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !163
  %12 = icmp eq i32 %11, 0, !dbg !165
  br i1 %12, label %22, label %13, !dbg !166

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !167
  %15 = icmp eq i32 %14, 1, !dbg !167
  br i1 %15, label %16, label %20, !dbg !167

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !167
  %18 = add i32 %17, 1, !dbg !167
  %19 = icmp ult i32 %18, 1, !dbg !167
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !168
  br label %22, !dbg !166

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !169

24:                                               ; preds = %22
  call void @verification_loop_bound(i32 noundef 2), !dbg !170
    #dbg_declare(ptr %5, !172, !DIExpression(), !174)
  store i32 0, ptr %5, align 4, !dbg !174
  br label %25, !dbg !175

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !176
  %27 = icmp eq i32 %26, 0, !dbg !178
  br i1 %27, label %37, label %28, !dbg !179

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !180
  %30 = icmp eq i32 %29, 1, !dbg !180
  br i1 %30, label %31, label %35, !dbg !180

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !180
  %33 = add i32 %32, 1, !dbg !180
  %34 = icmp ult i32 %33, 1, !dbg !180
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !181
  br label %37, !dbg !179

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !182

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !183
  call void @acquire(i32 noundef %40), !dbg !185
  call void @cs(), !dbg !186
  br label %41, !dbg !187

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !188
  %43 = add nsw i32 %42, 1, !dbg !188
  store i32 %43, ptr %5, align 4, !dbg !188
  br label %25, !dbg !189, !llvm.loop !190

44:                                               ; preds = %37
  call void @verification_loop_bound(i32 noundef 2), !dbg !192
    #dbg_declare(ptr %6, !193, !DIExpression(), !195)
  store i32 0, ptr %6, align 4, !dbg !195
  br label %45, !dbg !196

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !197
  %47 = icmp eq i32 %46, 0, !dbg !199
  br i1 %47, label %57, label %48, !dbg !200

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !201
  %50 = icmp eq i32 %49, 1, !dbg !201
  br i1 %50, label %51, label %55, !dbg !201

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !201
  %53 = add i32 %52, 1, !dbg !201
  %54 = icmp ult i32 %53, 1, !dbg !201
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !202
  br label %57, !dbg !200

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !203

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !204
  call void @release(i32 noundef %60), !dbg !206
  br label %61, !dbg !207

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !208
  %63 = add nsw i32 %62, 1, !dbg !208
  store i32 %63, ptr %6, align 4, !dbg !208
  br label %45, !dbg !209, !llvm.loop !210

64:                                               ; preds = %57
  br label %65, !dbg !212

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !213
  %67 = add nsw i32 %66, 1, !dbg !213
  store i32 %67, ptr %4, align 4, !dbg !213
  br label %10, !dbg !214, !llvm.loop !215

68:                                               ; preds = %22
  ret ptr null, !dbg !217
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !218 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !219, !DIExpression(), !220)
  br label %3, !dbg !221

3:                                                ; preds = %1
  br label %4, !dbg !222

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !224
  br label %6, !dbg !224

6:                                                ; preds = %4
  br label %7, !dbg !226

7:                                                ; preds = %6
  br label %8, !dbg !224

8:                                                ; preds = %7
  br label %9, !dbg !222

9:                                                ; preds = %8
  call void @ttaslock_acquire(ptr noundef @lock), !dbg !228
  ret void, !dbg !229
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ttaslock_acquire(ptr noundef %0) #0 !dbg !230 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !234, !DIExpression(), !235)
  br label %3, !dbg !236

3:                                                ; preds = %1, %12
  %4 = load ptr, ptr %2, align 8, !dbg !237
  %5 = getelementptr inbounds %struct.ttaslock_s, ptr %4, i32 0, i32 0, !dbg !239
  %6 = call i32 @vatomic32_await_eq_rlx(ptr noundef %5, i32 noundef 0), !dbg !240
  %7 = load ptr, ptr %2, align 8, !dbg !241
  %8 = getelementptr inbounds %struct.ttaslock_s, ptr %7, i32 0, i32 0, !dbg !243
  %9 = call i32 @vatomic32_xchg_acq(ptr noundef %8, i32 noundef 1), !dbg !244
  %10 = icmp ne i32 %9, 0, !dbg !244
  br i1 %10, label %12, label %11, !dbg !245

11:                                               ; preds = %3
  ret void, !dbg !246

12:                                               ; preds = %3
  br label %3, !dbg !236, !llvm.loop !248
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !250 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !251, !DIExpression(), !252)
  br label %3, !dbg !253

3:                                                ; preds = %1
  br label %4, !dbg !254

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !256
  br label %6, !dbg !256

6:                                                ; preds = %4
  br label %7, !dbg !258

7:                                                ; preds = %6
  br label %8, !dbg !256

8:                                                ; preds = %7
  br label %9, !dbg !254

9:                                                ; preds = %8
  call void @ttaslock_release(ptr noundef @lock), !dbg !260
  ret void, !dbg !261
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ttaslock_release(ptr noundef %0) #0 !dbg !262 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !263, !DIExpression(), !264)
  %3 = load ptr, ptr %2, align 8, !dbg !265
  %4 = getelementptr inbounds %struct.ttaslock_s, ptr %3, i32 0, i32 0, !dbg !266
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !267
  ret void, !dbg !268
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !269 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !274, !DIExpression(), !275)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !276, !DIExpression(), !277)
    #dbg_declare(ptr %5, !278, !DIExpression(), !279)
  %7 = load i32, ptr %4, align 4, !dbg !280
  store i32 %7, ptr %5, align 4, !dbg !279
    #dbg_declare(ptr %6, !281, !DIExpression(), !282)
  store i32 0, ptr %6, align 4, !dbg !282
  call void @verification_loop_begin(), !dbg !283
  br label %8, !dbg !283

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !285
  %9 = load ptr, ptr %3, align 8, !dbg !285
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !285
  store i32 %10, ptr %6, align 4, !dbg !285
  %11 = load i32, ptr %4, align 4, !dbg !285
  %12 = icmp ne i32 %10, %11, !dbg !285
  br i1 %12, label %13, label %14, !dbg !285

13:                                               ; preds = %8
  br label %15, !dbg !285

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !285
  br label %15, !dbg !285

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !285
  %17 = icmp ne i32 %16, 0, !dbg !283
  br i1 %17, label %18, label %23, !dbg !283

18:                                               ; preds = %15
  br label %19, !dbg !287

19:                                               ; preds = %18
  br label %20, !dbg !289

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !291
  store i32 %21, ptr %5, align 4, !dbg !292
  br label %22, !dbg !293

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !285
  br label %8, !dbg !285, !llvm.loop !294

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !296
  ret i32 %24, !dbg !297
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_xchg_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !298 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !300, !DIExpression(), !301)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !302, !DIExpression(), !303)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !304, !srcloc !305
    #dbg_declare(ptr %5, !306, !DIExpression(), !307)
  %8 = load ptr, ptr %3, align 8, !dbg !308
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !309
  %10 = load i32, ptr %4, align 4, !dbg !310
  store i32 %10, ptr %6, align 4, !dbg !311
  %11 = load i32, ptr %6, align 4, !dbg !311
  %12 = atomicrmw xchg ptr %9, i32 %11 acquire, align 4, !dbg !311
  store i32 %12, ptr %7, align 4, !dbg !311
  %13 = load i32, ptr %7, align 4, !dbg !311
  store i32 %13, ptr %5, align 4, !dbg !307
  call void asm sideeffect "", "~{memory}"() #5, !dbg !312, !srcloc !313
  %14 = load i32, ptr %5, align 4, !dbg !314
  ret i32 %14, !dbg !315
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !316 {
  ret void, !dbg !317
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !318 {
  ret void, !dbg !319
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !320 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !323, !DIExpression(), !324)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !325, !srcloc !326
    #dbg_declare(ptr %3, !327, !DIExpression(), !328)
  %5 = load ptr, ptr %2, align 8, !dbg !329
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !330
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !331
  store i32 %7, ptr %4, align 4, !dbg !331
  %8 = load i32, ptr %4, align 4, !dbg !331
  store i32 %8, ptr %3, align 4, !dbg !328
  call void asm sideeffect "", "~{memory}"() #5, !dbg !332, !srcloc !333
  %9 = load i32, ptr %3, align 4, !dbg !334
  ret i32 %9, !dbg !335
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !336 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !339, !DIExpression(), !340)
  ret void, !dbg !341
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !342 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !345, !DIExpression(), !346)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !347, !DIExpression(), !348)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !349, !srcloc !350
  %6 = load ptr, ptr %3, align 8, !dbg !351
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !352
  %8 = load i32, ptr %4, align 4, !dbg !353
  store i32 %8, ptr %5, align 4, !dbg !354
  %9 = load i32, ptr %5, align 4, !dbg !354
  store atomic i32 %9, ptr %7 release, align 4, !dbg !354
  call void asm sideeffect "", "~{memory}"() #5, !dbg !355, !srcloc !356
  ret void, !dbg !357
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/ttaslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "8dbb82070e6bcb3d2e06399fe3996491")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !34, !39, !0, !52}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 100, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 17)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 100, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 368, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 46)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 100, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 136, elements: !23)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !20, line: 101, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 176, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 22)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !41, line: 9, type: !42, isLocal: false, isDefinition: true)
!41 = !DIFile(filename: "libvsync/test/spinlock/ttaslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "8dbb82070e6bcb3d2e06399fe3996491")
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "ttaslock_t", file: !43, line: 25, baseType: !44)
!43 = !DIFile(filename: "libvsync/include/vsync/spinlock/ttaslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "eaeb65b23c75338883df4a99dfd88b04")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ttaslock_s", file: !43, line: 23, size: 32, elements: !45)
!45 = !{!46}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !44, file: !43, line: 24, baseType: !47, size: 32, align: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !48, line: 35, baseType: !49)
!48 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !48, line: 33, size: 32, align: 32, elements: !50)
!50 = !{!51}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !49, file: !48, line: 34, baseType: !11, size: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 89, type: !11, isLocal: true, isDefinition: true)
!54 = !{i32 7, !"Dwarf Version", i32 5}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"uwtable", i32 2}
!60 = !{i32 7, !"frame-pointer", i32 1}
!61 = !{!"Debian clang version 19.1.7 (3+b1)"}
!62 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 56, type: !63, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!63 = !DISubroutineType(types: !64)
!64 = !{null}
!65 = !DILocation(line: 58, column: 1, scope: !62)
!66 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 65, type: !63, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 67, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 74, type: !63, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 76, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "cs", scope: !20, file: !20, line: 92, type: !63, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!71 = !DILocation(line: 94, column: 11, scope: !70)
!72 = !DILocation(line: 95, column: 11, scope: !70)
!73 = !DILocation(line: 96, column: 1, scope: !70)
!74 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 98, type: !63, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!75 = !DILocation(line: 100, column: 5, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !20, line: 100, column: 5)
!77 = distinct !DILexicalBlock(scope: !74, file: !20, line: 100, column: 5)
!78 = !DILocation(line: 100, column: 5, scope: !77)
!79 = !DILocation(line: 101, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !81, file: !20, line: 101, column: 5)
!81 = distinct !DILexicalBlock(scope: !74, file: !20, line: 101, column: 5)
!82 = !DILocation(line: 101, column: 5, scope: !81)
!83 = !DILocation(line: 102, column: 1, scope: !74)
!84 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 137, type: !85, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!85 = !DISubroutineType(types: !86)
!86 = !{!87}
!87 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!88 = !{}
!89 = !DILocalVariable(name: "t", scope: !84, file: !20, line: 139, type: !90)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 192, elements: !93)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !92, line: 27, baseType: !10)
!92 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!93 = !{!94}
!94 = !DISubrange(count: 3)
!95 = !DILocation(line: 139, column: 15, scope: !84)
!96 = !DILocation(line: 147, column: 5, scope: !84)
!97 = !DILocation(line: 149, column: 5, scope: !84)
!98 = !DILocalVariable(name: "i", scope: !99, file: !20, line: 150, type: !6)
!99 = distinct !DILexicalBlock(scope: !84, file: !20, line: 150, column: 5)
!100 = !DILocation(line: 150, column: 21, scope: !99)
!101 = !DILocation(line: 150, column: 10, scope: !99)
!102 = !DILocation(line: 150, column: 28, scope: !103)
!103 = distinct !DILexicalBlock(scope: !99, file: !20, line: 150, column: 5)
!104 = !DILocation(line: 150, column: 30, scope: !103)
!105 = !DILocation(line: 150, column: 5, scope: !99)
!106 = !DILocation(line: 151, column: 33, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !20, line: 150, column: 47)
!108 = !DILocation(line: 151, column: 31, scope: !107)
!109 = !DILocation(line: 151, column: 53, scope: !107)
!110 = !DILocation(line: 151, column: 45, scope: !107)
!111 = !DILocation(line: 151, column: 15, scope: !107)
!112 = !DILocation(line: 152, column: 5, scope: !107)
!113 = !DILocation(line: 150, column: 43, scope: !103)
!114 = !DILocation(line: 150, column: 5, scope: !103)
!115 = distinct !{!115, !105, !116, !117}
!116 = !DILocation(line: 152, column: 5, scope: !99)
!117 = !{!"llvm.loop.mustprogress"}
!118 = !DILocation(line: 154, column: 5, scope: !84)
!119 = !DILocation(line: 156, column: 5, scope: !84)
!120 = !DILocalVariable(name: "i", scope: !121, file: !20, line: 157, type: !6)
!121 = distinct !DILexicalBlock(scope: !84, file: !20, line: 157, column: 5)
!122 = !DILocation(line: 157, column: 21, scope: !121)
!123 = !DILocation(line: 157, column: 10, scope: !121)
!124 = !DILocation(line: 157, column: 28, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !20, line: 157, column: 5)
!126 = !DILocation(line: 157, column: 30, scope: !125)
!127 = !DILocation(line: 157, column: 5, scope: !121)
!128 = !DILocation(line: 158, column: 30, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !20, line: 157, column: 47)
!130 = !DILocation(line: 158, column: 28, scope: !129)
!131 = !DILocation(line: 158, column: 15, scope: !129)
!132 = !DILocation(line: 159, column: 5, scope: !129)
!133 = !DILocation(line: 157, column: 43, scope: !125)
!134 = !DILocation(line: 157, column: 5, scope: !125)
!135 = distinct !{!135, !127, !136, !117}
!136 = !DILocation(line: 159, column: 5, scope: !121)
!137 = !DILocation(line: 166, column: 5, scope: !84)
!138 = !DILocation(line: 167, column: 5, scope: !84)
!139 = !DILocation(line: 169, column: 5, scope: !84)
!140 = distinct !DISubprogram(name: "verification_loop_bound", scope: !141, file: !141, line: 79, type: !142, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!141 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!142 = !DISubroutineType(types: !143)
!143 = !{null, !11}
!144 = !DILocalVariable(name: "bound", arg: 1, scope: !140, file: !141, line: 79, type: !11)
!145 = !DILocation(line: 79, column: 35, scope: !140)
!146 = !DILocation(line: 81, column: 27, scope: !140)
!147 = !DILocation(line: 81, column: 5, scope: !140)
!148 = !DILocation(line: 82, column: 1, scope: !140)
!149 = distinct !DISubprogram(name: "run", scope: !20, file: !20, line: 112, type: !150, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!150 = !DISubroutineType(types: !151)
!151 = !{!5, !5}
!152 = !DILocalVariable(name: "arg", arg: 1, scope: !149, file: !20, line: 112, type: !5)
!153 = !DILocation(line: 112, column: 11, scope: !149)
!154 = !DILocalVariable(name: "tid", scope: !149, file: !20, line: 114, type: !11)
!155 = !DILocation(line: 114, column: 15, scope: !149)
!156 = !DILocation(line: 114, column: 33, scope: !149)
!157 = !DILocation(line: 114, column: 21, scope: !149)
!158 = !DILocation(line: 118, column: 5, scope: !149)
!159 = !DILocalVariable(name: "i", scope: !160, file: !20, line: 119, type: !87)
!160 = distinct !DILexicalBlock(scope: !149, file: !20, line: 119, column: 5)
!161 = !DILocation(line: 119, column: 14, scope: !160)
!162 = !DILocation(line: 119, column: 10, scope: !160)
!163 = !DILocation(line: 119, column: 21, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !20, line: 119, column: 5)
!165 = !DILocation(line: 119, column: 23, scope: !164)
!166 = !DILocation(line: 119, column: 28, scope: !164)
!167 = !DILocation(line: 119, column: 31, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 119, column: 5, scope: !160)
!170 = !DILocation(line: 123, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !20, line: 119, column: 63)
!172 = !DILocalVariable(name: "j", scope: !173, file: !20, line: 124, type: !87)
!173 = distinct !DILexicalBlock(scope: !171, file: !20, line: 124, column: 9)
!174 = !DILocation(line: 124, column: 18, scope: !173)
!175 = !DILocation(line: 124, column: 14, scope: !173)
!176 = !DILocation(line: 124, column: 25, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !20, line: 124, column: 9)
!178 = !DILocation(line: 124, column: 27, scope: !177)
!179 = !DILocation(line: 124, column: 32, scope: !177)
!180 = !DILocation(line: 124, column: 35, scope: !177)
!181 = !DILocation(line: 0, scope: !177)
!182 = !DILocation(line: 124, column: 9, scope: !173)
!183 = !DILocation(line: 125, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !20, line: 124, column: 67)
!185 = !DILocation(line: 125, column: 13, scope: !184)
!186 = !DILocation(line: 126, column: 13, scope: !184)
!187 = !DILocation(line: 127, column: 9, scope: !184)
!188 = !DILocation(line: 124, column: 63, scope: !177)
!189 = !DILocation(line: 124, column: 9, scope: !177)
!190 = distinct !{!190, !182, !191, !117}
!191 = !DILocation(line: 127, column: 9, scope: !173)
!192 = !DILocation(line: 128, column: 9, scope: !171)
!193 = !DILocalVariable(name: "j", scope: !194, file: !20, line: 129, type: !87)
!194 = distinct !DILexicalBlock(scope: !171, file: !20, line: 129, column: 9)
!195 = !DILocation(line: 129, column: 18, scope: !194)
!196 = !DILocation(line: 129, column: 14, scope: !194)
!197 = !DILocation(line: 129, column: 25, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !20, line: 129, column: 9)
!199 = !DILocation(line: 129, column: 27, scope: !198)
!200 = !DILocation(line: 129, column: 32, scope: !198)
!201 = !DILocation(line: 129, column: 35, scope: !198)
!202 = !DILocation(line: 0, scope: !198)
!203 = !DILocation(line: 129, column: 9, scope: !194)
!204 = !DILocation(line: 130, column: 21, scope: !205)
!205 = distinct !DILexicalBlock(scope: !198, file: !20, line: 129, column: 67)
!206 = !DILocation(line: 130, column: 13, scope: !205)
!207 = !DILocation(line: 131, column: 9, scope: !205)
!208 = !DILocation(line: 129, column: 63, scope: !198)
!209 = !DILocation(line: 129, column: 9, scope: !198)
!210 = distinct !{!210, !203, !211, !117}
!211 = !DILocation(line: 131, column: 9, scope: !194)
!212 = !DILocation(line: 132, column: 5, scope: !171)
!213 = !DILocation(line: 119, column: 59, scope: !164)
!214 = !DILocation(line: 119, column: 5, scope: !164)
!215 = distinct !{!215, !169, !216, !117}
!216 = !DILocation(line: 132, column: 5, scope: !160)
!217 = !DILocation(line: 133, column: 5, scope: !149)
!218 = distinct !DISubprogram(name: "acquire", scope: !41, file: !41, line: 12, type: !142, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!219 = !DILocalVariable(name: "tid", arg: 1, scope: !218, file: !41, line: 12, type: !11)
!220 = !DILocation(line: 12, column: 19, scope: !218)
!221 = !DILocation(line: 14, column: 5, scope: !218)
!222 = !DILocation(line: 14, column: 5, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !41, line: 14, column: 5)
!224 = !DILocation(line: 14, column: 5, scope: !225)
!225 = distinct !DILexicalBlock(scope: !223, file: !41, line: 14, column: 5)
!226 = !DILocation(line: 14, column: 5, scope: !227)
!227 = distinct !DILexicalBlock(scope: !225, file: !41, line: 14, column: 5)
!228 = !DILocation(line: 15, column: 5, scope: !218)
!229 = !DILocation(line: 16, column: 1, scope: !218)
!230 = distinct !DISubprogram(name: "ttaslock_acquire", scope: !43, file: !43, line: 51, type: !231, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!231 = !DISubroutineType(types: !232)
!232 = !{null, !233}
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!234 = !DILocalVariable(name: "l", arg: 1, scope: !230, file: !43, line: 51, type: !233)
!235 = !DILocation(line: 51, column: 30, scope: !230)
!236 = !DILocation(line: 53, column: 5, scope: !230)
!237 = !DILocation(line: 54, column: 33, scope: !238)
!238 = distinct !DILexicalBlock(scope: !230, file: !43, line: 53, column: 18)
!239 = !DILocation(line: 54, column: 36, scope: !238)
!240 = !DILocation(line: 54, column: 9, scope: !238)
!241 = !DILocation(line: 55, column: 34, scope: !242)
!242 = distinct !DILexicalBlock(scope: !238, file: !43, line: 55, column: 13)
!243 = !DILocation(line: 55, column: 37, scope: !242)
!244 = !DILocation(line: 55, column: 14, scope: !242)
!245 = !DILocation(line: 55, column: 13, scope: !238)
!246 = !DILocation(line: 56, column: 13, scope: !247)
!247 = distinct !DILexicalBlock(scope: !242, file: !43, line: 55, column: 48)
!248 = distinct !{!248, !236, !249}
!249 = !DILocation(line: 58, column: 5, scope: !230)
!250 = distinct !DISubprogram(name: "release", scope: !41, file: !41, line: 19, type: !142, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!251 = !DILocalVariable(name: "tid", arg: 1, scope: !250, file: !41, line: 19, type: !11)
!252 = !DILocation(line: 19, column: 19, scope: !250)
!253 = !DILocation(line: 21, column: 5, scope: !250)
!254 = !DILocation(line: 21, column: 5, scope: !255)
!255 = distinct !DILexicalBlock(scope: !250, file: !41, line: 21, column: 5)
!256 = !DILocation(line: 21, column: 5, scope: !257)
!257 = distinct !DILexicalBlock(scope: !255, file: !41, line: 21, column: 5)
!258 = !DILocation(line: 21, column: 5, scope: !259)
!259 = distinct !DILexicalBlock(scope: !257, file: !41, line: 21, column: 5)
!260 = !DILocation(line: 23, column: 5, scope: !250)
!261 = !DILocation(line: 24, column: 1, scope: !250)
!262 = distinct !DISubprogram(name: "ttaslock_release", scope: !43, file: !43, line: 78, type: !231, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!263 = !DILocalVariable(name: "l", arg: 1, scope: !262, file: !43, line: 78, type: !233)
!264 = !DILocation(line: 78, column: 30, scope: !262)
!265 = !DILocation(line: 80, column: 26, scope: !262)
!266 = !DILocation(line: 80, column: 29, scope: !262)
!267 = !DILocation(line: 80, column: 5, scope: !262)
!268 = !DILocation(line: 81, column: 1, scope: !262)
!269 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !270, file: !270, line: 4407, type: !271, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!270 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!271 = !DISubroutineType(types: !272)
!272 = !{!11, !273, !11}
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!274 = !DILocalVariable(name: "a", arg: 1, scope: !269, file: !270, line: 4407, type: !273)
!275 = !DILocation(line: 4407, column: 37, scope: !269)
!276 = !DILocalVariable(name: "c", arg: 2, scope: !269, file: !270, line: 4407, type: !11)
!277 = !DILocation(line: 4407, column: 50, scope: !269)
!278 = !DILocalVariable(name: "ret", scope: !269, file: !270, line: 4409, type: !11)
!279 = !DILocation(line: 4409, column: 15, scope: !269)
!280 = !DILocation(line: 4409, column: 21, scope: !269)
!281 = !DILocalVariable(name: "o", scope: !269, file: !270, line: 4410, type: !11)
!282 = !DILocation(line: 4410, column: 15, scope: !269)
!283 = !DILocation(line: 4411, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !269, file: !270, line: 4411, column: 5)
!285 = !DILocation(line: 4411, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !284, file: !270, line: 4411, column: 5)
!287 = !DILocation(line: 4412, column: 9, scope: !288)
!288 = distinct !DILexicalBlock(scope: !286, file: !270, line: 4411, column: 52)
!289 = !DILocation(line: 4412, column: 9, scope: !290)
!290 = distinct !DILexicalBlock(scope: !288, file: !270, line: 4412, column: 9)
!291 = !DILocation(line: 4413, column: 15, scope: !288)
!292 = !DILocation(line: 4413, column: 13, scope: !288)
!293 = !DILocation(line: 4414, column: 5, scope: !288)
!294 = distinct !{!294, !283, !295, !117}
!295 = !DILocation(line: 4414, column: 5, scope: !284)
!296 = !DILocation(line: 4415, column: 12, scope: !269)
!297 = !DILocation(line: 4415, column: 5, scope: !269)
!298 = distinct !DISubprogram(name: "vatomic32_xchg_acq", scope: !299, file: !299, line: 728, type: !271, scopeLine: 729, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!299 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!300 = !DILocalVariable(name: "a", arg: 1, scope: !298, file: !299, line: 728, type: !273)
!301 = !DILocation(line: 728, column: 33, scope: !298)
!302 = !DILocalVariable(name: "v", arg: 2, scope: !298, file: !299, line: 728, type: !11)
!303 = !DILocation(line: 728, column: 46, scope: !298)
!304 = !DILocation(line: 730, column: 5, scope: !298)
!305 = !{i64 2147943417}
!306 = !DILocalVariable(name: "tmp", scope: !298, file: !299, line: 731, type: !11)
!307 = !DILocation(line: 731, column: 15, scope: !298)
!308 = !DILocation(line: 732, column: 10, scope: !298)
!309 = !DILocation(line: 732, column: 13, scope: !298)
!310 = !DILocation(line: 732, column: 28, scope: !298)
!311 = !DILocation(line: 731, column: 32, scope: !298)
!312 = !DILocation(line: 733, column: 5, scope: !298)
!313 = !{i64 2147943463}
!314 = !DILocation(line: 734, column: 12, scope: !298)
!315 = !DILocation(line: 734, column: 5, scope: !298)
!316 = distinct !DISubprogram(name: "verification_loop_begin", scope: !141, file: !141, line: 28, type: !63, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!317 = !DILocation(line: 31, column: 1, scope: !316)
!318 = distinct !DISubprogram(name: "verification_spin_start", scope: !141, file: !141, line: 33, type: !63, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!319 = !DILocation(line: 36, column: 1, scope: !318)
!320 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !299, file: !299, line: 201, type: !321, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!321 = !DISubroutineType(types: !322)
!322 = !{!11, !273}
!323 = !DILocalVariable(name: "a", arg: 1, scope: !320, file: !299, line: 201, type: !273)
!324 = !DILocation(line: 201, column: 33, scope: !320)
!325 = !DILocation(line: 203, column: 5, scope: !320)
!326 = !{i64 2147940309}
!327 = !DILocalVariable(name: "tmp", scope: !320, file: !299, line: 204, type: !11)
!328 = !DILocation(line: 204, column: 15, scope: !320)
!329 = !DILocation(line: 205, column: 10, scope: !320)
!330 = !DILocation(line: 205, column: 13, scope: !320)
!331 = !DILocation(line: 204, column: 32, scope: !320)
!332 = !DILocation(line: 206, column: 5, scope: !320)
!333 = !{i64 2147940355}
!334 = !DILocation(line: 207, column: 12, scope: !320)
!335 = !DILocation(line: 207, column: 5, scope: !320)
!336 = distinct !DISubprogram(name: "verification_spin_end", scope: !141, file: !141, line: 38, type: !337, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!337 = !DISubroutineType(types: !338)
!338 = !{null, !87}
!339 = !DILocalVariable(name: "v", arg: 1, scope: !336, file: !141, line: 38, type: !87)
!340 = !DILocation(line: 38, column: 27, scope: !336)
!341 = !DILocation(line: 41, column: 1, scope: !336)
!342 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !299, file: !299, line: 446, type: !343, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !273, !11}
!345 = !DILocalVariable(name: "a", arg: 1, scope: !342, file: !299, line: 446, type: !273)
!346 = !DILocation(line: 446, column: 34, scope: !342)
!347 = !DILocalVariable(name: "v", arg: 2, scope: !342, file: !299, line: 446, type: !11)
!348 = !DILocation(line: 446, column: 47, scope: !342)
!349 = !DILocation(line: 448, column: 5, scope: !342)
!350 = !{i64 2147941737}
!351 = !DILocation(line: 449, column: 23, scope: !342)
!352 = !DILocation(line: 449, column: 26, scope: !342)
!353 = !DILocation(line: 449, column: 30, scope: !342)
!354 = !DILocation(line: 449, column: 5, scope: !342)
!355 = !DILocation(line: 450, column: 5, scope: !342)
!356 = !{i64 2147941783}
!357 = !DILocation(line: 451, column: 1, scope: !342)
