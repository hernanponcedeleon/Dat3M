; ModuleID = '/opt/libvsync/verify/thread/mutex_slim.c'
source_filename = "/opt/libvsync/verify/thread/mutex_slim.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !48
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (2 + 0 + 0)\00", align 1, !dbg !33
@lock = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !38
@g_signal = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !50

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !61 {
  ret void, !dbg !64
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !65 {
  ret void, !dbg !66
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !67 {
  ret void, !dbg !68
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !69 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !70
  %2 = add i32 %1, 1, !dbg !70
  store i32 %2, ptr @g_cs_x, align 4, !dbg !70
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !71
  %4 = add i32 %3, 1, !dbg !71
  store i32 %4, ptr @g_cs_y, align 4, !dbg !71
  ret void, !dbg !72
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !73 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !74
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !74
  %3 = icmp eq i32 %1, %2, !dbg !74
  br i1 %3, label %4, label %5, !dbg !77

4:                                                ; preds = %0
  br label %6, !dbg !77

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !74
  unreachable, !dbg !74

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !78
  %8 = icmp eq i32 %7, 2, !dbg !78
  br i1 %8, label %9, label %10, !dbg !81

9:                                                ; preds = %6
  br label %11, !dbg !81

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !78
  unreachable, !dbg !78

11:                                               ; preds = %9
  ret void, !dbg !82
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !83 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !88, !DIExpression(), !95)
  call void @init(), !dbg !96
    #dbg_declare(ptr %3, !97, !DIExpression(), !99)
  store i32 0, ptr %3, align 4, !dbg !99
  br label %5, !dbg !100

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !101
  %7 = icmp ult i32 %6, 2, !dbg !103
  br i1 %7, label %8, label %17, !dbg !104

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !105
  %10 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %9, !dbg !107
  %11 = load i32, ptr %3, align 4, !dbg !108
  %12 = inttoptr i32 %11 to ptr, !dbg !109
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !110
  br label %14, !dbg !111

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !112
  %16 = add i32 %15, 1, !dbg !112
  store i32 %16, ptr %3, align 4, !dbg !112
  br label %5, !dbg !113, !llvm.loop !114

17:                                               ; preds = %5
  call void @post(), !dbg !117
    #dbg_declare(ptr %4, !118, !DIExpression(), !120)
  store i32 0, ptr %4, align 4, !dbg !120
  br label %18, !dbg !121

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !122
  %20 = icmp ult i32 %19, 2, !dbg !124
  br i1 %20, label %21, label %29, !dbg !125

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !126
  %23 = getelementptr inbounds [2 x i32], ptr %2, i32 0, i32 %22, !dbg !128
  %24 = load i32, ptr %23, align 4, !dbg !128
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !129
  br label %26, !dbg !130

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !131
  %28 = add i32 %27, 1, !dbg !131
  store i32 %28, ptr %4, align 4, !dbg !131
  br label %18, !dbg !132, !llvm.loop !133

29:                                               ; preds = %18
  call void @check(), !dbg !135
  call void @fini(), !dbg !136
  ret i32 0, !dbg !137
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !138 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !141, !DIExpression(), !142)
    #dbg_declare(ptr %3, !143, !DIExpression(), !144)
  %7 = load ptr, ptr %2, align 4, !dbg !145
  %8 = ptrtoint ptr %7 to i32, !dbg !146
  store i32 %8, ptr %3, align 4, !dbg !144
    #dbg_declare(ptr %4, !147, !DIExpression(), !149)
  store i32 0, ptr %4, align 4, !dbg !149
  br label %9, !dbg !150

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !151
  %11 = icmp eq i32 %10, 0, !dbg !153
  br i1 %11, label %21, label %12, !dbg !154

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !155
  %14 = icmp eq i32 %13, 1, !dbg !155
  br i1 %14, label %15, label %19, !dbg !155

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !155
  %17 = add i32 %16, 1, !dbg !155
  %18 = icmp ult i32 %17, 1, !dbg !155
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !156
  br label %21, !dbg !154

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !157

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !158, !DIExpression(), !161)
  store i32 0, ptr %5, align 4, !dbg !161
  br label %24, !dbg !162

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !163
  %26 = icmp eq i32 %25, 0, !dbg !165
  br i1 %26, label %36, label %27, !dbg !166

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !167
  %29 = icmp eq i32 %28, 1, !dbg !167
  br i1 %29, label %30, label %34, !dbg !167

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !167
  %32 = add i32 %31, 1, !dbg !167
  %33 = icmp ult i32 %32, 1, !dbg !167
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !168
  br label %36, !dbg !166

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !169

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !170
  call void @acquire(i32 noundef %39), !dbg !172
  call void @cs(), !dbg !173
  br label %40, !dbg !174

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !175
  %42 = add nsw i32 %41, 1, !dbg !175
  store i32 %42, ptr %5, align 4, !dbg !175
  br label %24, !dbg !176, !llvm.loop !177

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !179, !DIExpression(), !181)
  store i32 0, ptr %6, align 4, !dbg !181
  br label %44, !dbg !182

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !183
  %46 = icmp eq i32 %45, 0, !dbg !185
  br i1 %46, label %56, label %47, !dbg !186

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !187
  %49 = icmp eq i32 %48, 1, !dbg !187
  br i1 %49, label %50, label %54, !dbg !187

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !187
  %52 = add i32 %51, 1, !dbg !187
  %53 = icmp ult i32 %52, 1, !dbg !187
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !188
  br label %56, !dbg !186

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !189

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !190
  call void @release(i32 noundef %59), !dbg !192
  br label %60, !dbg !193

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !194
  %62 = add nsw i32 %61, 1, !dbg !194
  store i32 %62, ptr %6, align 4, !dbg !194
  br label %44, !dbg !195, !llvm.loop !196

63:                                               ; preds = %56
  br label %64, !dbg !198

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !199
  %66 = add nsw i32 %65, 1, !dbg !199
  store i32 %66, ptr %4, align 4, !dbg !199
  br label %9, !dbg !200, !llvm.loop !201

67:                                               ; preds = %21
  ret ptr null, !dbg !203
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !204 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
  br label %3, !dbg !209

3:                                                ; preds = %1
  br label %4, !dbg !210

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !212
  br label %6, !dbg !212

6:                                                ; preds = %4
  br label %7, !dbg !214

7:                                                ; preds = %6
  br label %8, !dbg !212

8:                                                ; preds = %7
  br label %9, !dbg !210

9:                                                ; preds = %8
  call void @vmutex_acquire(ptr noundef @lock), !dbg !216
  ret void, !dbg !217
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_acquire(ptr noundef %0) #0 !dbg !218 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !222, !DIExpression(), !223)
  %3 = load ptr, ptr %2, align 4, !dbg !224
  %4 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %3, i32 noundef 0, i32 noundef 1), !dbg !226
  %5 = icmp eq i32 %4, 0, !dbg !227
  br i1 %5, label %6, label %7, !dbg !228

6:                                                ; preds = %1
  br label %14, !dbg !229

7:                                                ; preds = %1
  br label %8, !dbg !231

8:                                                ; preds = %12, %7
  %9 = load ptr, ptr %2, align 4, !dbg !232
  %10 = call i32 @vatomic32_xchg_acq(ptr noundef %9, i32 noundef 2), !dbg !233
  %11 = icmp ne i32 %10, 0, !dbg !234
  br i1 %11, label %12, label %14, !dbg !231

12:                                               ; preds = %8
  %13 = load ptr, ptr %2, align 4, !dbg !235
  call void @vfutex_wait(ptr noundef %13, i32 noundef 2), !dbg !237
  br label %8, !dbg !231, !llvm.loop !238

14:                                               ; preds = %6, %8
  ret void, !dbg !240
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !241 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !242, !DIExpression(), !243)
  br label %3, !dbg !244

3:                                                ; preds = %1
  br label %4, !dbg !245

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !247
  br label %6, !dbg !247

6:                                                ; preds = %4
  br label %7, !dbg !249

7:                                                ; preds = %6
  br label %8, !dbg !247

8:                                                ; preds = %7
  br label %9, !dbg !245

9:                                                ; preds = %8
  call void @vmutex_release(ptr noundef @lock), !dbg !251
  ret void, !dbg !252
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_release(ptr noundef %0) #0 !dbg !253 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !254, !DIExpression(), !255)
  %3 = load ptr, ptr %2, align 4, !dbg !256
  %4 = call i32 @vatomic32_xchg_rel(ptr noundef %3, i32 noundef 0), !dbg !258
  %5 = icmp eq i32 %4, 1, !dbg !259
  br i1 %5, label %6, label %7, !dbg !260

6:                                                ; preds = %1
  br label %9, !dbg !261

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4, !dbg !263
  call void @vfutex_wake(ptr noundef %8, i32 noundef 1), !dbg !264
  br label %9, !dbg !265

9:                                                ; preds = %7, %6
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !266 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !271, !DIExpression(), !272)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !273, !DIExpression(), !274)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !275, !DIExpression(), !276)
    #dbg_declare(ptr %7, !277, !DIExpression(), !278)
  %10 = load i32, ptr %5, align 4, !dbg !279
  store i32 %10, ptr %7, align 4, !dbg !278
  call void asm sideeffect "", "~{memory}"() #5, !dbg !280, !srcloc !281
  %11 = load ptr, ptr %4, align 4, !dbg !282
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !283
  %13 = load i32, ptr %6, align 4, !dbg !284
  store i32 %13, ptr %8, align 4, !dbg !285
  %14 = load i32, ptr %7, align 4, !dbg !285
  %15 = load i32, ptr %8, align 4, !dbg !285
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !285
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !285
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !285
  br i1 %18, label %20, label %19, !dbg !285

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !285
  br label %20, !dbg !285

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !285
  store i8 %21, ptr %9, align 1, !dbg !285
  %22 = load i8, ptr %9, align 1, !dbg !285
  %23 = trunc i8 %22 to i1, !dbg !285
  call void asm sideeffect "", "~{memory}"() #5, !dbg !286, !srcloc !287
  %24 = load i32, ptr %7, align 4, !dbg !288
  ret i32 %24, !dbg !289
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !290 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !293, !DIExpression(), !294)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !295, !DIExpression(), !296)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !297, !srcloc !298
    #dbg_declare(ptr %5, !299, !DIExpression(), !300)
  %8 = load ptr, ptr %3, align 4, !dbg !301
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !302
  %10 = load i32, ptr %4, align 4, !dbg !303
  store i32 %10, ptr %6, align 4, !dbg !304
  %11 = load i32, ptr %6, align 4, !dbg !304
  %12 = atomicrmw xchg ptr %9, i32 %11 acquire, align 4, !dbg !304
  store i32 %12, ptr %7, align 4, !dbg !304
  %13 = load i32, ptr %7, align 4, !dbg !304
  store i32 %13, ptr %5, align 4, !dbg !300
  call void asm sideeffect "", "~{memory}"() #5, !dbg !305, !srcloc !306
  %14 = load i32, ptr %5, align 4, !dbg !307
  ret i32 %14, !dbg !308
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !309 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !312, !DIExpression(), !313)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !314, !DIExpression(), !315)
    #dbg_declare(ptr %5, !316, !DIExpression(), !317)
  %6 = call i32 @vatomic32_read_acq(ptr noundef @g_signal), !dbg !318
  store i32 %6, ptr %5, align 4, !dbg !317
  %7 = load ptr, ptr %3, align 4, !dbg !319
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !321
  %9 = load i32, ptr %4, align 4, !dbg !322
  %10 = icmp ne i32 %8, %9, !dbg !323
  br i1 %10, label %11, label %12, !dbg !324

11:                                               ; preds = %2
  br label %15, !dbg !325

12:                                               ; preds = %2
  %13 = load i32, ptr %5, align 4, !dbg !326
  %14 = call i32 @vatomic32_await_neq_rlx(ptr noundef @g_signal, i32 noundef %13), !dbg !327
  br label %15, !dbg !328

15:                                               ; preds = %12, %11
  ret void, !dbg !328
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !329 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !334, !DIExpression(), !335)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !336, !srcloc !337
    #dbg_declare(ptr %3, !338, !DIExpression(), !339)
  %5 = load ptr, ptr %2, align 4, !dbg !340
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !341
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !342
  store i32 %7, ptr %4, align 4, !dbg !342
  %8 = load i32, ptr %4, align 4, !dbg !342
  store i32 %8, ptr %3, align 4, !dbg !339
  call void asm sideeffect "", "~{memory}"() #5, !dbg !343, !srcloc !344
  %9 = load i32, ptr %3, align 4, !dbg !345
  ret i32 %9, !dbg !346
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !347 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !348, !DIExpression(), !349)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !350, !srcloc !351
    #dbg_declare(ptr %3, !352, !DIExpression(), !353)
  %5 = load ptr, ptr %2, align 4, !dbg !354
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !355
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !356
  store i32 %7, ptr %4, align 4, !dbg !356
  %8 = load i32, ptr %4, align 4, !dbg !356
  store i32 %8, ptr %3, align 4, !dbg !353
  call void asm sideeffect "", "~{memory}"() #5, !dbg !357, !srcloc !358
  %9 = load i32, ptr %3, align 4, !dbg !359
  ret i32 %9, !dbg !360
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !361 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !365, !DIExpression(), !366)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !367, !DIExpression(), !368)
    #dbg_declare(ptr %5, !369, !DIExpression(), !370)
  store i32 0, ptr %5, align 4, !dbg !370
    #dbg_declare(ptr %6, !371, !DIExpression(), !373)
  store i32 0, ptr %6, align 4, !dbg !373
  br label %7, !dbg !373

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !374
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !374
  store i32 %9, ptr %5, align 4, !dbg !374
  %10 = load i32, ptr %5, align 4, !dbg !374
  %11 = load i32, ptr %4, align 4, !dbg !374
  %12 = icmp eq i32 %10, %11, !dbg !374
  %13 = zext i1 %12 to i32, !dbg !374
  store i32 %13, ptr %6, align 4, !dbg !374
  %14 = load i32, ptr %6, align 4, !dbg !374
  %15 = icmp ne i32 %14, 0, !dbg !373
  br i1 %15, label %16, label %19, !dbg !373

16:                                               ; preds = %7
  br label %17, !dbg !376

17:                                               ; preds = %16
  br label %18, !dbg !378

18:                                               ; preds = %17
  br label %7, !dbg !374, !llvm.loop !380

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !382
  ret i32 %20, !dbg !383
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !384 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !385, !DIExpression(), !386)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !387, !DIExpression(), !388)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !389, !srcloc !390
    #dbg_declare(ptr %5, !391, !DIExpression(), !392)
  %8 = load ptr, ptr %3, align 4, !dbg !393
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !394
  %10 = load i32, ptr %4, align 4, !dbg !395
  store i32 %10, ptr %6, align 4, !dbg !396
  %11 = load i32, ptr %6, align 4, !dbg !396
  %12 = atomicrmw xchg ptr %9, i32 %11 release, align 4, !dbg !396
  store i32 %12, ptr %7, align 4, !dbg !396
  %13 = load i32, ptr %7, align 4, !dbg !396
  store i32 %13, ptr %5, align 4, !dbg !392
  call void asm sideeffect "", "~{memory}"() #5, !dbg !397, !srcloc !398
  %14 = load i32, ptr %5, align 4, !dbg !399
  ret i32 %14, !dbg !400
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !401 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !402, !DIExpression(), !403)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !404, !DIExpression(), !405)
  br label %5, !dbg !406

5:                                                ; preds = %2
  br label %6, !dbg !407

6:                                                ; preds = %5
  %7 = load ptr, ptr %3, align 4, !dbg !409
  br label %8, !dbg !409

8:                                                ; preds = %6
  %9 = load i32, ptr %4, align 4, !dbg !411
  br label %10, !dbg !411

10:                                               ; preds = %8
  br label %11, !dbg !413

11:                                               ; preds = %10
  br label %12, !dbg !411

12:                                               ; preds = %11
  br label %13, !dbg !409

13:                                               ; preds = %12
  br label %14, !dbg !407

14:                                               ; preds = %13
  call void @vatomic32_inc_rel(ptr noundef @g_signal), !dbg !415
  ret void, !dbg !416
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !417 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !420, !DIExpression(), !421)
  %3 = load ptr, ptr %2, align 4, !dbg !422
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !423
  ret void, !dbg !424
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !425 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !428, !DIExpression(), !429)
  %3 = load ptr, ptr %2, align 4, !dbg !430
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !431
  ret i32 %4, !dbg !432
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !433 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !434, !DIExpression(), !435)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !436, !DIExpression(), !437)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !438, !srcloc !439
    #dbg_declare(ptr %5, !440, !DIExpression(), !441)
  %8 = load ptr, ptr %3, align 4, !dbg !442
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !443
  %10 = load i32, ptr %4, align 4, !dbg !444
  store i32 %10, ptr %6, align 4, !dbg !445
  %11 = load i32, ptr %6, align 4, !dbg !445
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !445
  store i32 %12, ptr %7, align 4, !dbg !445
  %13 = load i32, ptr %7, align 4, !dbg !445
  store i32 %13, ptr %5, align 4, !dbg !441
  call void asm sideeffect "", "~{memory}"() #5, !dbg !446, !srcloc !447
  %14 = load i32, ptr %5, align 4, !dbg !448
  ret i32 %14, !dbg !449
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!53, !54, !55, !56, !57, !58, !59}
!llvm.ident = !{!60}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 105, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/mutex_slim.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "963951ff69d7d8cad314a68bef47a4cb")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !10)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !{!17, !24, !29, !33, !38, !0, !48, !50}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 17)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 408, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 51)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !22)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !19, line: 118, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 176, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 22)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !40, line: 15, type: !41, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/verify/thread/mutex_slim.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "963951ff69d7d8cad314a68bef47a4cb")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vmutex_t", file: !42, line: 25, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/thread/mutex/slim.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "27dcc88e2bb8a3190a8074ef8aeaed94")
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !44, line: 35, baseType: !45)
!44 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !44, line: 33, size: 32, align: 32, elements: !46)
!46 = !{!47}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !45, file: !44, line: 34, baseType: !11, size: 32)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 106, type: !11, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "g_signal", scope: !2, file: !52, line: 21, type: !43, isLocal: true, isDefinition: true)
!52 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex_mock_safety.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d683ad2e45b1b0d8213e213f2a464d8b")
!53 = !{i32 7, !"Dwarf Version", i32 5}
!54 = !{i32 2, !"Debug Info Version", i32 3}
!55 = !{i32 1, !"wchar_size", i32 4}
!56 = !{i32 1, !"min_enum_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"frame-pointer", i32 2}
!60 = !{!"Debian clang version 19.1.7 (3+b1)"}
!61 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 73, type: !62, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !DILocation(line: 75, column: 1, scope: !61)
!65 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 82, type: !62, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!66 = !DILocation(line: 84, column: 1, scope: !65)
!67 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 91, type: !62, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!68 = !DILocation(line: 93, column: 1, scope: !67)
!69 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 109, type: !62, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DILocation(line: 111, column: 11, scope: !69)
!71 = !DILocation(line: 112, column: 11, scope: !69)
!72 = !DILocation(line: 113, column: 1, scope: !69)
!73 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 115, type: !62, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!74 = !DILocation(line: 117, column: 5, scope: !75)
!75 = distinct !DILexicalBlock(scope: !76, file: !19, line: 117, column: 5)
!76 = distinct !DILexicalBlock(scope: !73, file: !19, line: 117, column: 5)
!77 = !DILocation(line: 117, column: 5, scope: !76)
!78 = !DILocation(line: 118, column: 5, scope: !79)
!79 = distinct !DILexicalBlock(scope: !80, file: !19, line: 118, column: 5)
!80 = distinct !DILexicalBlock(scope: !73, file: !19, line: 118, column: 5)
!81 = !DILocation(line: 118, column: 5, scope: !80)
!82 = !DILocation(line: 119, column: 1, scope: !73)
!83 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 145, type: !84, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!84 = !DISubroutineType(types: !85)
!85 = !{!86}
!86 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!87 = !{}
!88 = !DILocalVariable(name: "t", scope: !83, file: !19, line: 147, type: !89)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 64, elements: !93)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !91, line: 27, baseType: !92)
!91 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!92 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!93 = !{!94}
!94 = !DISubrange(count: 2)
!95 = !DILocation(line: 147, column: 15, scope: !83)
!96 = !DILocation(line: 154, column: 5, scope: !83)
!97 = !DILocalVariable(name: "i", scope: !98, file: !19, line: 156, type: !6)
!98 = distinct !DILexicalBlock(scope: !83, file: !19, line: 156, column: 5)
!99 = !DILocation(line: 156, column: 21, scope: !98)
!100 = !DILocation(line: 156, column: 10, scope: !98)
!101 = !DILocation(line: 156, column: 28, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !19, line: 156, column: 5)
!103 = !DILocation(line: 156, column: 30, scope: !102)
!104 = !DILocation(line: 156, column: 5, scope: !98)
!105 = !DILocation(line: 157, column: 33, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !19, line: 156, column: 47)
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
!117 = !DILocation(line: 160, column: 5, scope: !83)
!118 = !DILocalVariable(name: "i", scope: !119, file: !19, line: 162, type: !6)
!119 = distinct !DILexicalBlock(scope: !83, file: !19, line: 162, column: 5)
!120 = !DILocation(line: 162, column: 21, scope: !119)
!121 = !DILocation(line: 162, column: 10, scope: !119)
!122 = !DILocation(line: 162, column: 28, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !19, line: 162, column: 5)
!124 = !DILocation(line: 162, column: 30, scope: !123)
!125 = !DILocation(line: 162, column: 5, scope: !119)
!126 = !DILocation(line: 163, column: 30, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !19, line: 162, column: 47)
!128 = !DILocation(line: 163, column: 28, scope: !127)
!129 = !DILocation(line: 163, column: 15, scope: !127)
!130 = !DILocation(line: 164, column: 5, scope: !127)
!131 = !DILocation(line: 162, column: 43, scope: !123)
!132 = !DILocation(line: 162, column: 5, scope: !123)
!133 = distinct !{!133, !125, !134, !116}
!134 = !DILocation(line: 164, column: 5, scope: !119)
!135 = !DILocation(line: 171, column: 5, scope: !83)
!136 = !DILocation(line: 172, column: 5, scope: !83)
!137 = !DILocation(line: 174, column: 5, scope: !83)
!138 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 123, type: !139, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!139 = !DISubroutineType(types: !140)
!140 = !{!5, !5}
!141 = !DILocalVariable(name: "arg", arg: 1, scope: !138, file: !19, line: 123, type: !5)
!142 = !DILocation(line: 123, column: 11, scope: !138)
!143 = !DILocalVariable(name: "tid", scope: !138, file: !19, line: 125, type: !11)
!144 = !DILocation(line: 125, column: 15, scope: !138)
!145 = !DILocation(line: 125, column: 33, scope: !138)
!146 = !DILocation(line: 125, column: 21, scope: !138)
!147 = !DILocalVariable(name: "i", scope: !148, file: !19, line: 129, type: !86)
!148 = distinct !DILexicalBlock(scope: !138, file: !19, line: 129, column: 5)
!149 = !DILocation(line: 129, column: 14, scope: !148)
!150 = !DILocation(line: 129, column: 10, scope: !148)
!151 = !DILocation(line: 129, column: 21, scope: !152)
!152 = distinct !DILexicalBlock(scope: !148, file: !19, line: 129, column: 5)
!153 = !DILocation(line: 129, column: 23, scope: !152)
!154 = !DILocation(line: 129, column: 28, scope: !152)
!155 = !DILocation(line: 129, column: 31, scope: !152)
!156 = !DILocation(line: 0, scope: !152)
!157 = !DILocation(line: 129, column: 5, scope: !148)
!158 = !DILocalVariable(name: "j", scope: !159, file: !19, line: 133, type: !86)
!159 = distinct !DILexicalBlock(scope: !160, file: !19, line: 133, column: 9)
!160 = distinct !DILexicalBlock(scope: !152, file: !19, line: 129, column: 63)
!161 = !DILocation(line: 133, column: 18, scope: !159)
!162 = !DILocation(line: 133, column: 14, scope: !159)
!163 = !DILocation(line: 133, column: 25, scope: !164)
!164 = distinct !DILexicalBlock(scope: !159, file: !19, line: 133, column: 9)
!165 = !DILocation(line: 133, column: 27, scope: !164)
!166 = !DILocation(line: 133, column: 32, scope: !164)
!167 = !DILocation(line: 133, column: 35, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 133, column: 9, scope: !159)
!170 = !DILocation(line: 134, column: 21, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !19, line: 133, column: 67)
!172 = !DILocation(line: 134, column: 13, scope: !171)
!173 = !DILocation(line: 135, column: 13, scope: !171)
!174 = !DILocation(line: 136, column: 9, scope: !171)
!175 = !DILocation(line: 133, column: 63, scope: !164)
!176 = !DILocation(line: 133, column: 9, scope: !164)
!177 = distinct !{!177, !169, !178, !116}
!178 = !DILocation(line: 136, column: 9, scope: !159)
!179 = !DILocalVariable(name: "j", scope: !180, file: !19, line: 137, type: !86)
!180 = distinct !DILexicalBlock(scope: !160, file: !19, line: 137, column: 9)
!181 = !DILocation(line: 137, column: 18, scope: !180)
!182 = !DILocation(line: 137, column: 14, scope: !180)
!183 = !DILocation(line: 137, column: 25, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !19, line: 137, column: 9)
!185 = !DILocation(line: 137, column: 27, scope: !184)
!186 = !DILocation(line: 137, column: 32, scope: !184)
!187 = !DILocation(line: 137, column: 35, scope: !184)
!188 = !DILocation(line: 0, scope: !184)
!189 = !DILocation(line: 137, column: 9, scope: !180)
!190 = !DILocation(line: 138, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !184, file: !19, line: 137, column: 67)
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
!204 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 18, type: !205, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !11}
!207 = !DILocalVariable(name: "tid", arg: 1, scope: !204, file: !40, line: 18, type: !11)
!208 = !DILocation(line: 18, column: 19, scope: !204)
!209 = !DILocation(line: 20, column: 5, scope: !204)
!210 = !DILocation(line: 20, column: 5, scope: !211)
!211 = distinct !DILexicalBlock(scope: !204, file: !40, line: 20, column: 5)
!212 = !DILocation(line: 20, column: 5, scope: !213)
!213 = distinct !DILexicalBlock(scope: !211, file: !40, line: 20, column: 5)
!214 = !DILocation(line: 20, column: 5, scope: !215)
!215 = distinct !DILexicalBlock(scope: !213, file: !40, line: 20, column: 5)
!216 = !DILocation(line: 21, column: 5, scope: !204)
!217 = !DILocation(line: 22, column: 1, scope: !204)
!218 = distinct !DISubprogram(name: "vmutex_acquire", scope: !42, file: !42, line: 43, type: !219, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!219 = !DISubroutineType(types: !220)
!220 = !{null, !221}
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!222 = !DILocalVariable(name: "m", arg: 1, scope: !218, file: !42, line: 43, type: !221)
!223 = !DILocation(line: 43, column: 26, scope: !218)
!224 = !DILocation(line: 45, column: 31, scope: !225)
!225 = distinct !DILexicalBlock(scope: !218, file: !42, line: 45, column: 9)
!226 = !DILocation(line: 45, column: 9, scope: !225)
!227 = !DILocation(line: 45, column: 42, scope: !225)
!228 = !DILocation(line: 45, column: 9, scope: !218)
!229 = !DILocation(line: 46, column: 9, scope: !230)
!230 = distinct !DILexicalBlock(scope: !225, file: !42, line: 45, column: 49)
!231 = !DILocation(line: 49, column: 5, scope: !218)
!232 = !DILocation(line: 49, column: 31, scope: !218)
!233 = !DILocation(line: 49, column: 12, scope: !218)
!234 = !DILocation(line: 49, column: 38, scope: !218)
!235 = !DILocation(line: 50, column: 21, scope: !236)
!236 = distinct !DILexicalBlock(scope: !218, file: !42, line: 49, column: 44)
!237 = !DILocation(line: 50, column: 9, scope: !236)
!238 = distinct !{!238, !231, !239, !116}
!239 = !DILocation(line: 51, column: 5, scope: !218)
!240 = !DILocation(line: 52, column: 1, scope: !218)
!241 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 25, type: !205, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !87)
!242 = !DILocalVariable(name: "tid", arg: 1, scope: !241, file: !40, line: 25, type: !11)
!243 = !DILocation(line: 25, column: 19, scope: !241)
!244 = !DILocation(line: 27, column: 5, scope: !241)
!245 = !DILocation(line: 27, column: 5, scope: !246)
!246 = distinct !DILexicalBlock(scope: !241, file: !40, line: 27, column: 5)
!247 = !DILocation(line: 27, column: 5, scope: !248)
!248 = distinct !DILexicalBlock(scope: !246, file: !40, line: 27, column: 5)
!249 = !DILocation(line: 27, column: 5, scope: !250)
!250 = distinct !DILexicalBlock(scope: !248, file: !40, line: 27, column: 5)
!251 = !DILocation(line: 28, column: 5, scope: !241)
!252 = !DILocation(line: 29, column: 1, scope: !241)
!253 = distinct !DISubprogram(name: "vmutex_release", scope: !42, file: !42, line: 59, type: !219, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!254 = !DILocalVariable(name: "m", arg: 1, scope: !253, file: !42, line: 59, type: !221)
!255 = !DILocation(line: 59, column: 26, scope: !253)
!256 = !DILocation(line: 61, column: 28, scope: !257)
!257 = distinct !DILexicalBlock(scope: !253, file: !42, line: 61, column: 9)
!258 = !DILocation(line: 61, column: 9, scope: !257)
!259 = !DILocation(line: 61, column: 35, scope: !257)
!260 = !DILocation(line: 61, column: 9, scope: !253)
!261 = !DILocation(line: 62, column: 9, scope: !262)
!262 = distinct !DILexicalBlock(scope: !257, file: !42, line: 61, column: 42)
!263 = !DILocation(line: 64, column: 17, scope: !253)
!264 = !DILocation(line: 64, column: 5, scope: !253)
!265 = !DILocation(line: 65, column: 1, scope: !253)
!266 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !267, file: !267, line: 1083, type: !268, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!267 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!268 = !DISubroutineType(types: !269)
!269 = !{!11, !270, !11, !11}
!270 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!271 = !DILocalVariable(name: "a", arg: 1, scope: !266, file: !267, line: 1083, type: !270)
!272 = !DILocation(line: 1083, column: 36, scope: !266)
!273 = !DILocalVariable(name: "e", arg: 2, scope: !266, file: !267, line: 1083, type: !11)
!274 = !DILocation(line: 1083, column: 49, scope: !266)
!275 = !DILocalVariable(name: "v", arg: 3, scope: !266, file: !267, line: 1083, type: !11)
!276 = !DILocation(line: 1083, column: 62, scope: !266)
!277 = !DILocalVariable(name: "exp", scope: !266, file: !267, line: 1085, type: !11)
!278 = !DILocation(line: 1085, column: 15, scope: !266)
!279 = !DILocation(line: 1085, column: 32, scope: !266)
!280 = !DILocation(line: 1086, column: 5, scope: !266)
!281 = !{i64 2147950499}
!282 = !DILocation(line: 1087, column: 34, scope: !266)
!283 = !DILocation(line: 1087, column: 37, scope: !266)
!284 = !DILocation(line: 1087, column: 58, scope: !266)
!285 = !DILocation(line: 1087, column: 5, scope: !266)
!286 = !DILocation(line: 1089, column: 5, scope: !266)
!287 = !{i64 2147950541}
!288 = !DILocation(line: 1090, column: 12, scope: !266)
!289 = !DILocation(line: 1090, column: 5, scope: !266)
!290 = distinct !DISubprogram(name: "vatomic32_xchg_acq", scope: !267, file: !267, line: 710, type: !291, scopeLine: 711, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!291 = !DISubroutineType(types: !292)
!292 = !{!11, !270, !11}
!293 = !DILocalVariable(name: "a", arg: 1, scope: !290, file: !267, line: 710, type: !270)
!294 = !DILocation(line: 710, column: 33, scope: !290)
!295 = !DILocalVariable(name: "v", arg: 2, scope: !290, file: !267, line: 710, type: !11)
!296 = !DILocation(line: 710, column: 46, scope: !290)
!297 = !DILocation(line: 712, column: 5, scope: !290)
!298 = !{i64 2147948609}
!299 = !DILocalVariable(name: "tmp", scope: !290, file: !267, line: 713, type: !11)
!300 = !DILocation(line: 713, column: 15, scope: !290)
!301 = !DILocation(line: 714, column: 41, scope: !290)
!302 = !DILocation(line: 714, column: 44, scope: !290)
!303 = !DILocation(line: 714, column: 59, scope: !290)
!304 = !DILocation(line: 714, column: 20, scope: !290)
!305 = !DILocation(line: 715, column: 5, scope: !290)
!306 = !{i64 2147948649}
!307 = !DILocation(line: 716, column: 12, scope: !290)
!308 = !DILocation(line: 716, column: 5, scope: !290)
!309 = distinct !DISubprogram(name: "vfutex_wait", scope: !52, file: !52, line: 24, type: !310, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!310 = !DISubroutineType(types: !311)
!311 = !{null, !270, !11}
!312 = !DILocalVariable(name: "m", arg: 1, scope: !309, file: !52, line: 24, type: !270)
!313 = !DILocation(line: 24, column: 26, scope: !309)
!314 = !DILocalVariable(name: "v", arg: 2, scope: !309, file: !52, line: 24, type: !11)
!315 = !DILocation(line: 24, column: 39, scope: !309)
!316 = !DILocalVariable(name: "s", scope: !309, file: !52, line: 26, type: !11)
!317 = !DILocation(line: 26, column: 15, scope: !309)
!318 = !DILocation(line: 26, column: 19, scope: !309)
!319 = !DILocation(line: 27, column: 28, scope: !320)
!320 = distinct !DILexicalBlock(scope: !309, file: !52, line: 27, column: 9)
!321 = !DILocation(line: 27, column: 9, scope: !320)
!322 = !DILocation(line: 27, column: 34, scope: !320)
!323 = !DILocation(line: 27, column: 31, scope: !320)
!324 = !DILocation(line: 27, column: 9, scope: !309)
!325 = !DILocation(line: 28, column: 9, scope: !320)
!326 = !DILocation(line: 29, column: 40, scope: !309)
!327 = !DILocation(line: 29, column: 5, scope: !309)
!328 = !DILocation(line: 30, column: 1, scope: !309)
!329 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !267, file: !267, line: 179, type: !330, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!330 = !DISubroutineType(types: !331)
!331 = !{!11, !332}
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !333, size: 32)
!333 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !43)
!334 = !DILocalVariable(name: "a", arg: 1, scope: !329, file: !267, line: 179, type: !332)
!335 = !DILocation(line: 179, column: 39, scope: !329)
!336 = !DILocation(line: 181, column: 5, scope: !329)
!337 = !{i64 2147945645}
!338 = !DILocalVariable(name: "tmp", scope: !329, file: !267, line: 182, type: !11)
!339 = !DILocation(line: 182, column: 15, scope: !329)
!340 = !DILocation(line: 182, column: 49, scope: !329)
!341 = !DILocation(line: 182, column: 52, scope: !329)
!342 = !DILocation(line: 182, column: 32, scope: !329)
!343 = !DILocation(line: 183, column: 5, scope: !329)
!344 = !{i64 2147945685}
!345 = !DILocation(line: 184, column: 12, scope: !329)
!346 = !DILocation(line: 184, column: 5, scope: !329)
!347 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !267, file: !267, line: 193, type: !330, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!348 = !DILocalVariable(name: "a", arg: 1, scope: !347, file: !267, line: 193, type: !332)
!349 = !DILocation(line: 193, column: 39, scope: !347)
!350 = !DILocation(line: 195, column: 5, scope: !347)
!351 = !{i64 2147945723}
!352 = !DILocalVariable(name: "tmp", scope: !347, file: !267, line: 196, type: !11)
!353 = !DILocation(line: 196, column: 15, scope: !347)
!354 = !DILocation(line: 196, column: 49, scope: !347)
!355 = !DILocation(line: 196, column: 52, scope: !347)
!356 = !DILocation(line: 196, column: 32, scope: !347)
!357 = !DILocation(line: 197, column: 5, scope: !347)
!358 = !{i64 2147945763}
!359 = !DILocation(line: 198, column: 12, scope: !347)
!360 = !DILocation(line: 198, column: 5, scope: !347)
!361 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !362, file: !362, line: 4268, type: !363, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!362 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!363 = !DISubroutineType(types: !364)
!364 = !{!11, !332, !11}
!365 = !DILocalVariable(name: "a", arg: 1, scope: !361, file: !362, line: 4268, type: !332)
!366 = !DILocation(line: 4268, column: 44, scope: !361)
!367 = !DILocalVariable(name: "c", arg: 2, scope: !361, file: !362, line: 4268, type: !11)
!368 = !DILocation(line: 4268, column: 57, scope: !361)
!369 = !DILocalVariable(name: "cur", scope: !361, file: !362, line: 4270, type: !11)
!370 = !DILocation(line: 4270, column: 15, scope: !361)
!371 = !DILocalVariable(name: "tmp", scope: !372, file: !362, line: 4271, type: !86)
!372 = distinct !DILexicalBlock(scope: !361, file: !362, line: 4271, column: 5)
!373 = !DILocation(line: 4271, column: 5, scope: !372)
!374 = !DILocation(line: 4271, column: 5, scope: !375)
!375 = distinct !DILexicalBlock(scope: !372, file: !362, line: 4271, column: 5)
!376 = !DILocation(line: 4272, column: 9, scope: !377)
!377 = distinct !DILexicalBlock(scope: !375, file: !362, line: 4271, column: 59)
!378 = !DILocation(line: 4272, column: 9, scope: !379)
!379 = distinct !DILexicalBlock(scope: !377, file: !362, line: 4272, column: 9)
!380 = distinct !{!380, !373, !381, !116}
!381 = !DILocation(line: 4273, column: 5, scope: !372)
!382 = !DILocation(line: 4274, column: 12, scope: !361)
!383 = !DILocation(line: 4274, column: 5, scope: !361)
!384 = distinct !DISubprogram(name: "vatomic32_xchg_rel", scope: !267, file: !267, line: 725, type: !291, scopeLine: 726, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!385 = !DILocalVariable(name: "a", arg: 1, scope: !384, file: !267, line: 725, type: !270)
!386 = !DILocation(line: 725, column: 33, scope: !384)
!387 = !DILocalVariable(name: "v", arg: 2, scope: !384, file: !267, line: 725, type: !11)
!388 = !DILocation(line: 725, column: 46, scope: !384)
!389 = !DILocation(line: 727, column: 5, scope: !384)
!390 = !{i64 2147948687}
!391 = !DILocalVariable(name: "tmp", scope: !384, file: !267, line: 728, type: !11)
!392 = !DILocation(line: 728, column: 15, scope: !384)
!393 = !DILocation(line: 729, column: 41, scope: !384)
!394 = !DILocation(line: 729, column: 44, scope: !384)
!395 = !DILocation(line: 729, column: 59, scope: !384)
!396 = !DILocation(line: 729, column: 20, scope: !384)
!397 = !DILocation(line: 730, column: 5, scope: !384)
!398 = !{i64 2147948727}
!399 = !DILocation(line: 731, column: 12, scope: !384)
!400 = !DILocation(line: 731, column: 5, scope: !384)
!401 = distinct !DISubprogram(name: "vfutex_wake", scope: !52, file: !52, line: 33, type: !310, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!402 = !DILocalVariable(name: "m", arg: 1, scope: !401, file: !52, line: 33, type: !270)
!403 = !DILocation(line: 33, column: 26, scope: !401)
!404 = !DILocalVariable(name: "v", arg: 2, scope: !401, file: !52, line: 33, type: !11)
!405 = !DILocation(line: 33, column: 39, scope: !401)
!406 = !DILocation(line: 35, column: 5, scope: !401)
!407 = !DILocation(line: 35, column: 5, scope: !408)
!408 = distinct !DILexicalBlock(scope: !401, file: !52, line: 35, column: 5)
!409 = !DILocation(line: 35, column: 5, scope: !410)
!410 = distinct !DILexicalBlock(scope: !408, file: !52, line: 35, column: 5)
!411 = !DILocation(line: 35, column: 5, scope: !412)
!412 = distinct !DILexicalBlock(scope: !410, file: !52, line: 35, column: 5)
!413 = !DILocation(line: 35, column: 5, scope: !414)
!414 = distinct !DILexicalBlock(scope: !412, file: !52, line: 35, column: 5)
!415 = !DILocation(line: 36, column: 5, scope: !401)
!416 = !DILocation(line: 37, column: 1, scope: !401)
!417 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !362, file: !362, line: 2946, type: !418, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!418 = !DISubroutineType(types: !419)
!419 = !{null, !270}
!420 = !DILocalVariable(name: "a", arg: 1, scope: !417, file: !362, line: 2946, type: !270)
!421 = !DILocation(line: 2946, column: 32, scope: !417)
!422 = !DILocation(line: 2948, column: 33, scope: !417)
!423 = !DILocation(line: 2948, column: 11, scope: !417)
!424 = !DILocation(line: 2949, column: 1, scope: !417)
!425 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !362, file: !362, line: 2506, type: !426, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!426 = !DISubroutineType(types: !427)
!427 = !{!11, !270}
!428 = !DILocalVariable(name: "a", arg: 1, scope: !425, file: !362, line: 2506, type: !270)
!429 = !DILocation(line: 2506, column: 36, scope: !425)
!430 = !DILocation(line: 2508, column: 34, scope: !425)
!431 = !DILocation(line: 2508, column: 12, scope: !425)
!432 = !DILocation(line: 2508, column: 5, scope: !425)
!433 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !267, file: !267, line: 2379, type: !291, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !87)
!434 = !DILocalVariable(name: "a", arg: 1, scope: !433, file: !267, line: 2379, type: !270)
!435 = !DILocation(line: 2379, column: 36, scope: !433)
!436 = !DILocalVariable(name: "v", arg: 2, scope: !433, file: !267, line: 2379, type: !11)
!437 = !DILocation(line: 2379, column: 49, scope: !433)
!438 = !DILocation(line: 2381, column: 5, scope: !433)
!439 = !{i64 2147957159}
!440 = !DILocalVariable(name: "tmp", scope: !433, file: !267, line: 2382, type: !11)
!441 = !DILocation(line: 2382, column: 15, scope: !433)
!442 = !DILocation(line: 2382, column: 52, scope: !433)
!443 = !DILocation(line: 2382, column: 55, scope: !433)
!444 = !DILocation(line: 2382, column: 59, scope: !433)
!445 = !DILocation(line: 2382, column: 32, scope: !433)
!446 = !DILocation(line: 2383, column: 5, scope: !433)
!447 = !{i64 2147957199}
!448 = !DILocation(line: 2384, column: 12, scope: !433)
!449 = !DILocation(line: 2384, column: 5, scope: !433)
