; ModuleID = '/opt/libvsync/verify/thread/mutex_slim.c'
source_filename = "/opt/libvsync/verify/thread/mutex_slim.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !51
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !21
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !26
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !30
@lock = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !35
@.str.3 = private unnamed_addr constant [18 x i8] c"futex_wait failed\00", align 1, !dbg !53
@.str.4 = private unnamed_addr constant [18 x i8] c"futex_wake failed\00", align 1, !dbg !59

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !69 {
  ret void, !dbg !72
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !73 {
  ret void, !dbg !74
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !75 {
  ret void, !dbg !76
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !77 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !78
  %2 = add i32 %1, 1, !dbg !78
  store i32 %2, ptr @g_cs_x, align 4, !dbg !78
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !79
  %4 = add i32 %3, 1, !dbg !79
  store i32 %4, ptr @g_cs_y, align 4, !dbg !79
  ret void, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !81 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !82
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !82
  %3 = icmp eq i32 %1, %2, !dbg !82
  br i1 %3, label %4, label %5, !dbg !85

4:                                                ; preds = %0
  br label %6, !dbg !85

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #7, !dbg !82
  unreachable, !dbg !82

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !86
  %8 = icmp eq i32 %7, 3, !dbg !86
  br i1 %8, label %9, label %10, !dbg !89

9:                                                ; preds = %6
  br label %11, !dbg !89

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #7, !dbg !86
  unreachable, !dbg !86

11:                                               ; preds = %9
  ret void, !dbg !90
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !91 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !95, !DIExpression(), !101)
  call void @init(), !dbg !102
    #dbg_declare(ptr %3, !103, !DIExpression(), !105)
  store i64 0, ptr %3, align 8, !dbg !105
  br label %5, !dbg !106

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !107
  %7 = icmp ult i64 %6, 3, !dbg !109
  br i1 %7, label %8, label %17, !dbg !110

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !111
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !113
  %11 = load i64, ptr %3, align 8, !dbg !114
  %12 = inttoptr i64 %11 to ptr, !dbg !115
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #8, !dbg !116
  br label %14, !dbg !117

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !118
  %16 = add i64 %15, 1, !dbg !118
  store i64 %16, ptr %3, align 8, !dbg !118
  br label %5, !dbg !119, !llvm.loop !120

17:                                               ; preds = %5
  call void @post(), !dbg !123
    #dbg_declare(ptr %4, !124, !DIExpression(), !126)
  store i64 0, ptr %4, align 8, !dbg !126
  br label %18, !dbg !127

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !128
  %20 = icmp ult i64 %19, 3, !dbg !130
  br i1 %20, label %21, label %29, !dbg !131

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !132
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !134
  %24 = load i64, ptr %23, align 8, !dbg !134
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !135
  br label %26, !dbg !136

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !137
  %28 = add i64 %27, 1, !dbg !137
  store i64 %28, ptr %4, align 8, !dbg !137
  br label %18, !dbg !138, !llvm.loop !139

29:                                               ; preds = %18
  call void @check(), !dbg !141
  call void @fini(), !dbg !142
  ret i32 0, !dbg !143
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !144 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !147, !DIExpression(), !148)
    #dbg_declare(ptr %3, !149, !DIExpression(), !150)
  %7 = load ptr, ptr %2, align 8, !dbg !151
  %8 = ptrtoint ptr %7 to i64, !dbg !152
  %9 = trunc i64 %8 to i32, !dbg !152
  store i32 %9, ptr %3, align 4, !dbg !150
    #dbg_declare(ptr %4, !153, !DIExpression(), !155)
  store i32 0, ptr %4, align 4, !dbg !155
  br label %10, !dbg !156

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !157
  %12 = icmp eq i32 %11, 0, !dbg !159
  br i1 %12, label %22, label %13, !dbg !160

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !161
  %15 = icmp eq i32 %14, 1, !dbg !161
  br i1 %15, label %16, label %20, !dbg !161

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !161
  %18 = add i32 %17, 1, !dbg !161
  %19 = icmp ult i32 %18, 1, !dbg !161
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !162
  br label %22, !dbg !160

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !163

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !164, !DIExpression(), !167)
  store i32 0, ptr %5, align 4, !dbg !167
  br label %25, !dbg !168

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !169
  %27 = icmp eq i32 %26, 0, !dbg !171
  br i1 %27, label %37, label %28, !dbg !172

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !173
  %30 = icmp eq i32 %29, 1, !dbg !173
  br i1 %30, label %31, label %35, !dbg !173

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !173
  %33 = add i32 %32, 1, !dbg !173
  %34 = icmp ult i32 %33, 1, !dbg !173
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !174
  br label %37, !dbg !172

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !175

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !176
  call void @acquire(i32 noundef %40), !dbg !178
  call void @cs(), !dbg !179
  br label %41, !dbg !180

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !181
  %43 = add nsw i32 %42, 1, !dbg !181
  store i32 %43, ptr %5, align 4, !dbg !181
  br label %25, !dbg !182, !llvm.loop !183

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !185, !DIExpression(), !187)
  store i32 0, ptr %6, align 4, !dbg !187
  br label %45, !dbg !188

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !189
  %47 = icmp eq i32 %46, 0, !dbg !191
  br i1 %47, label %57, label %48, !dbg !192

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !193
  %50 = icmp eq i32 %49, 1, !dbg !193
  br i1 %50, label %51, label %55, !dbg !193

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !193
  %53 = add i32 %52, 1, !dbg !193
  %54 = icmp ult i32 %53, 1, !dbg !193
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !194
  br label %57, !dbg !192

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !195

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !196
  call void @release(i32 noundef %60), !dbg !198
  br label %61, !dbg !199

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !200
  %63 = add nsw i32 %62, 1, !dbg !200
  store i32 %63, ptr %6, align 4, !dbg !200
  br label %45, !dbg !201, !llvm.loop !202

64:                                               ; preds = %57
  br label %65, !dbg !204

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !205
  %67 = add nsw i32 %66, 1, !dbg !205
  store i32 %67, ptr %4, align 4, !dbg !205
  br label %10, !dbg !206, !llvm.loop !207

68:                                               ; preds = %22
  ret ptr null, !dbg !209
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !210 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !213, !DIExpression(), !214)
  br label %3, !dbg !215

3:                                                ; preds = %1
  br label %4, !dbg !216

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !218
  br label %6, !dbg !218

6:                                                ; preds = %4
  br label %7, !dbg !220

7:                                                ; preds = %6
  br label %8, !dbg !218

8:                                                ; preds = %7
  br label %9, !dbg !216

9:                                                ; preds = %8
  call void @vmutex_acquire(ptr noundef @lock), !dbg !222
  ret void, !dbg !223
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vmutex_acquire(ptr noundef %0) #0 !dbg !224 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !228, !DIExpression(), !229)
  %3 = load ptr, ptr %2, align 8, !dbg !230
  %4 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %3, i32 noundef 0, i32 noundef 1), !dbg !232
  %5 = icmp eq i32 %4, 0, !dbg !233
  br i1 %5, label %6, label %7, !dbg !234

6:                                                ; preds = %1
  br label %14, !dbg !235

7:                                                ; preds = %1
  br label %8, !dbg !237

8:                                                ; preds = %12, %7
  %9 = load ptr, ptr %2, align 8, !dbg !238
  %10 = call i32 @vatomic32_xchg_acq(ptr noundef %9, i32 noundef 2), !dbg !239
  %11 = icmp ne i32 %10, 0, !dbg !240
  br i1 %11, label %12, label %14, !dbg !237

12:                                               ; preds = %8
  %13 = load ptr, ptr %2, align 8, !dbg !241
  call void @vfutex_wait(ptr noundef %13, i32 noundef 2), !dbg !243
  br label %8, !dbg !237, !llvm.loop !244

14:                                               ; preds = %6, %8
  ret void, !dbg !246
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !247 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
  br label %3, !dbg !250

3:                                                ; preds = %1
  br label %4, !dbg !251

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !253
  br label %6, !dbg !253

6:                                                ; preds = %4
  br label %7, !dbg !255

7:                                                ; preds = %6
  br label %8, !dbg !253

8:                                                ; preds = %7
  br label %9, !dbg !251

9:                                                ; preds = %8
  call void @vmutex_release(ptr noundef @lock), !dbg !257
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vmutex_release(ptr noundef %0) #0 !dbg !259 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !260, !DIExpression(), !261)
  %3 = load ptr, ptr %2, align 8, !dbg !262
  %4 = call i32 @vatomic32_xchg_rel(ptr noundef %3, i32 noundef 0), !dbg !264
  %5 = icmp eq i32 %4, 1, !dbg !265
  br i1 %5, label %6, label %7, !dbg !266

6:                                                ; preds = %1
  br label %9, !dbg !267

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 8, !dbg !269
  call void @vfutex_wake(ptr noundef %8, i32 noundef 1), !dbg !270
  br label %9, !dbg !271

9:                                                ; preds = %7, %6
  ret void, !dbg !271
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !272 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !277, !DIExpression(), !278)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !279, !DIExpression(), !280)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !281, !DIExpression(), !282)
    #dbg_declare(ptr %7, !283, !DIExpression(), !284)
    #dbg_declare(ptr %8, !285, !DIExpression(), !286)
  %9 = load i32, ptr %6, align 4, !dbg !287
  %10 = load i32, ptr %5, align 4, !dbg !288
  %11 = load ptr, ptr %4, align 8, !dbg !289
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !290
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #8, !dbg !291, !srcloc !292
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !291
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !291
  store i32 %14, ptr %7, align 4, !dbg !291
  store i32 %15, ptr %8, align 4, !dbg !291
  %16 = load i32, ptr %7, align 4, !dbg !293
  ret i32 %16, !dbg !294
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_xchg_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !295 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !298, !DIExpression(), !299)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !300, !DIExpression(), !301)
    #dbg_declare(ptr %5, !302, !DIExpression(), !303)
    #dbg_declare(ptr %6, !304, !DIExpression(), !305)
  %7 = load i32, ptr %4, align 4, !dbg !306
  %8 = load ptr, ptr %3, align 8, !dbg !307
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !308
  %10 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldaxr ${0:w}, $3\0Astxr  ${1:w}, ${2:w}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(i32 %7, ptr elementtype(i32) %9) #8, !dbg !309, !srcloc !310
  %11 = extractvalue { i32, i32 } %10, 0, !dbg !309
  %12 = extractvalue { i32, i32 } %10, 1, !dbg !309
  store i32 %11, ptr %5, align 4, !dbg !309
  store i32 %12, ptr %6, align 4, !dbg !309
  %13 = load i32, ptr %5, align 4, !dbg !311
  ret i32 %13, !dbg !312
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !313 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !316, !DIExpression(), !317)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !318, !DIExpression(), !319)
    #dbg_declare(ptr %5, !320, !DIExpression(), !322)
  store i64 0, ptr %5, align 8, !dbg !322
  %6 = load ptr, ptr %3, align 8, !dbg !323
  %7 = load i32, ptr %4, align 4, !dbg !324
  %8 = call i64 @_vfutex_call(ptr noundef %6, i32 noundef 0, i32 noundef %7), !dbg !325
  store i64 %8, ptr %5, align 8, !dbg !326
  %9 = load i64, ptr %5, align 8, !dbg !327
  %10 = icmp eq i64 %9, -1, !dbg !329
  br i1 %10, label %11, label %16, !dbg !330

11:                                               ; preds = %2
  %12 = call ptr @__errno_location() #9, !dbg !331
  %13 = load i32, ptr %12, align 4, !dbg !331
  %14 = icmp eq i32 %13, 11, !dbg !332
  br i1 %14, label %15, label %16, !dbg !333

15:                                               ; preds = %11
  br label %24, !dbg !334

16:                                               ; preds = %11, %2
  %17 = load i64, ptr %5, align 8, !dbg !336
  %18 = icmp eq i64 %17, -1, !dbg !338
  br i1 %18, label %19, label %24, !dbg !339

19:                                               ; preds = %16
  %20 = call ptr @__errno_location() #9, !dbg !340
  %21 = load i32, ptr %20, align 4, !dbg !340
  %22 = icmp ne i32 %21, 11, !dbg !341
  br i1 %22, label %23, label %24, !dbg !342

23:                                               ; preds = %19
  call void @perror(ptr noundef @.str.3) #10, !dbg !343
  call void @exit(i32 noundef 1) #11, !dbg !345
  unreachable, !dbg !345

24:                                               ; preds = %15, %19, %16
  ret void, !dbg !346
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i64 @_vfutex_call(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !347 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !350, !DIExpression(), !351)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !352, !DIExpression(), !353)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !354, !DIExpression(), !355)
  %7 = load ptr, ptr %4, align 8, !dbg !356
  %8 = load i32, ptr %5, align 4, !dbg !357
  %9 = load i32, ptr %6, align 4, !dbg !358
  %10 = call i64 (i64, ...) @syscall(i64 noundef 98, ptr noundef %7, i32 noundef %8, i32 noundef %9, ptr noundef null, ptr noundef null, i32 noundef 0) #8, !dbg !359
  ret i64 %10, !dbg !360
}

; Function Attrs: nounwind willreturn memory(none)
declare ptr @__errno_location() #4

; Function Attrs: cold
declare void @perror(ptr noundef) #5

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #6

; Function Attrs: nounwind
declare i64 @syscall(i64 noundef, ...) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_xchg_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !361 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !362, !DIExpression(), !363)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !364, !DIExpression(), !365)
    #dbg_declare(ptr %5, !366, !DIExpression(), !367)
    #dbg_declare(ptr %6, !368, !DIExpression(), !369)
  %7 = load i32, ptr %4, align 4, !dbg !370
  %8 = load ptr, ptr %3, align 8, !dbg !371
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !372
  %10 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldxr ${0:w}, $3\0Astlxr  ${1:w}, ${2:w}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(i32 %7, ptr elementtype(i32) %9) #8, !dbg !373, !srcloc !374
  %11 = extractvalue { i32, i32 } %10, 0, !dbg !373
  %12 = extractvalue { i32, i32 } %10, 1, !dbg !373
  store i32 %11, ptr %5, align 4, !dbg !373
  store i32 %12, ptr %6, align 4, !dbg !373
  %13 = load i32, ptr %5, align 4, !dbg !375
  ret i32 %13, !dbg !376
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !377 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !378, !DIExpression(), !379)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !380, !DIExpression(), !381)
    #dbg_declare(ptr %5, !382, !DIExpression(), !383)
  store i64 0, ptr %5, align 8, !dbg !383
  %6 = load ptr, ptr %3, align 8, !dbg !384
  %7 = load i32, ptr %4, align 4, !dbg !385
  %8 = call i64 @_vfutex_call(ptr noundef %6, i32 noundef 1, i32 noundef %7), !dbg !386
  store i64 %8, ptr %5, align 8, !dbg !387
  %9 = load i64, ptr %5, align 8, !dbg !388
  %10 = icmp eq i64 %9, -1, !dbg !390
  br i1 %10, label %11, label %12, !dbg !391

11:                                               ; preds = %2
  call void @perror(ptr noundef @.str.4) #10, !dbg !392
  call void @exit(i32 noundef 1) #11, !dbg !394
  unreachable, !dbg !394

12:                                               ; preds = %2
  ret void, !dbg !395
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind willreturn memory(none) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { cold "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #7 = { cold noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { nounwind willreturn memory(none) }
attributes #10 = { cold }
attributes #11 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!61, !62, !63, !64, !65, !66, !67}
!llvm.ident = !{!68}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !16, line: 105, type: !45, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/mutex_slim.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "963951ff69d7d8cad314a68bef47a4cb")
!4 = !{!5, !6, !11, !12}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !{!14, !21, !26, !30, !35, !0, !51, !53, !59}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !16, line: 117, type: !17, isLocal: true, isDefinition: true)
!16 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 136, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!19 = !{!20}
!20 = !DISubrange(count: 17)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !16, line: 117, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 408, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 51)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !16, line: 117, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 136, elements: !19)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !16, line: 118, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 176, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 22)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !37, line: 15, type: !38, isLocal: false, isDefinition: true)
!37 = !DIFile(filename: "libvsync/verify/thread/mutex_slim.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "963951ff69d7d8cad314a68bef47a4cb")
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "vmutex_t", file: !39, line: 25, baseType: !40)
!39 = !DIFile(filename: "libvsync/include/vsync/thread/mutex/slim.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "27dcc88e2bb8a3190a8074ef8aeaed94")
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !41, line: 35, baseType: !42)
!41 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !41, line: 33, size: 32, align: 32, elements: !43)
!43 = !{!44}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !42, file: !41, line: 34, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !46)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !47, line: 26, baseType: !48)
!47 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !49, line: 42, baseType: !50)
!49 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!50 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !16, line: 106, type: !45, isLocal: true, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !55, line: 63, type: !56, isLocal: true, isDefinition: true)
!55 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "2645bce9ef3727b31a9bbd7f439ca28b")
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 144, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 18)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !55, line: 74, type: !56, isLocal: true, isDefinition: true)
!61 = !{i32 7, !"Dwarf Version", i32 5}
!62 = !{i32 2, !"Debug Info Version", i32 3}
!63 = !{i32 1, !"wchar_size", i32 4}
!64 = !{i32 8, !"PIC Level", i32 2}
!65 = !{i32 7, !"PIE Level", i32 2}
!66 = !{i32 7, !"uwtable", i32 2}
!67 = !{i32 7, !"frame-pointer", i32 1}
!68 = !{!"Debian clang version 19.1.7 (3+b1)"}
!69 = distinct !DISubprogram(name: "init", scope: !16, file: !16, line: 73, type: !70, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!70 = !DISubroutineType(types: !71)
!71 = !{null}
!72 = !DILocation(line: 75, column: 1, scope: !69)
!73 = distinct !DISubprogram(name: "post", scope: !16, file: !16, line: 82, type: !70, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!74 = !DILocation(line: 84, column: 1, scope: !73)
!75 = distinct !DISubprogram(name: "fini", scope: !16, file: !16, line: 91, type: !70, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 93, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "cs", scope: !16, file: !16, line: 109, type: !70, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 111, column: 11, scope: !77)
!79 = !DILocation(line: 112, column: 11, scope: !77)
!80 = !DILocation(line: 113, column: 1, scope: !77)
!81 = distinct !DISubprogram(name: "check", scope: !16, file: !16, line: 115, type: !70, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!82 = !DILocation(line: 117, column: 5, scope: !83)
!83 = distinct !DILexicalBlock(scope: !84, file: !16, line: 117, column: 5)
!84 = distinct !DILexicalBlock(scope: !81, file: !16, line: 117, column: 5)
!85 = !DILocation(line: 117, column: 5, scope: !84)
!86 = !DILocation(line: 118, column: 5, scope: !87)
!87 = distinct !DILexicalBlock(scope: !88, file: !16, line: 118, column: 5)
!88 = distinct !DILexicalBlock(scope: !81, file: !16, line: 118, column: 5)
!89 = !DILocation(line: 118, column: 5, scope: !88)
!90 = !DILocation(line: 119, column: 1, scope: !81)
!91 = distinct !DISubprogram(name: "main", scope: !16, file: !16, line: 145, type: !92, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!92 = !DISubroutineType(types: !93)
!93 = !{!12}
!94 = !{}
!95 = !DILocalVariable(name: "t", scope: !91, file: !16, line: 147, type: !96)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 192, elements: !99)
!97 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !98, line: 27, baseType: !10)
!98 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!99 = !{!100}
!100 = !DISubrange(count: 3)
!101 = !DILocation(line: 147, column: 15, scope: !91)
!102 = !DILocation(line: 154, column: 5, scope: !91)
!103 = !DILocalVariable(name: "i", scope: !104, file: !16, line: 156, type: !6)
!104 = distinct !DILexicalBlock(scope: !91, file: !16, line: 156, column: 5)
!105 = !DILocation(line: 156, column: 21, scope: !104)
!106 = !DILocation(line: 156, column: 10, scope: !104)
!107 = !DILocation(line: 156, column: 28, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !16, line: 156, column: 5)
!109 = !DILocation(line: 156, column: 30, scope: !108)
!110 = !DILocation(line: 156, column: 5, scope: !104)
!111 = !DILocation(line: 157, column: 33, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !16, line: 156, column: 47)
!113 = !DILocation(line: 157, column: 31, scope: !112)
!114 = !DILocation(line: 157, column: 53, scope: !112)
!115 = !DILocation(line: 157, column: 45, scope: !112)
!116 = !DILocation(line: 157, column: 15, scope: !112)
!117 = !DILocation(line: 158, column: 5, scope: !112)
!118 = !DILocation(line: 156, column: 43, scope: !108)
!119 = !DILocation(line: 156, column: 5, scope: !108)
!120 = distinct !{!120, !110, !121, !122}
!121 = !DILocation(line: 158, column: 5, scope: !104)
!122 = !{!"llvm.loop.mustprogress"}
!123 = !DILocation(line: 160, column: 5, scope: !91)
!124 = !DILocalVariable(name: "i", scope: !125, file: !16, line: 162, type: !6)
!125 = distinct !DILexicalBlock(scope: !91, file: !16, line: 162, column: 5)
!126 = !DILocation(line: 162, column: 21, scope: !125)
!127 = !DILocation(line: 162, column: 10, scope: !125)
!128 = !DILocation(line: 162, column: 28, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !16, line: 162, column: 5)
!130 = !DILocation(line: 162, column: 30, scope: !129)
!131 = !DILocation(line: 162, column: 5, scope: !125)
!132 = !DILocation(line: 163, column: 30, scope: !133)
!133 = distinct !DILexicalBlock(scope: !129, file: !16, line: 162, column: 47)
!134 = !DILocation(line: 163, column: 28, scope: !133)
!135 = !DILocation(line: 163, column: 15, scope: !133)
!136 = !DILocation(line: 164, column: 5, scope: !133)
!137 = !DILocation(line: 162, column: 43, scope: !129)
!138 = !DILocation(line: 162, column: 5, scope: !129)
!139 = distinct !{!139, !131, !140, !122}
!140 = !DILocation(line: 164, column: 5, scope: !125)
!141 = !DILocation(line: 171, column: 5, scope: !91)
!142 = !DILocation(line: 172, column: 5, scope: !91)
!143 = !DILocation(line: 174, column: 5, scope: !91)
!144 = distinct !DISubprogram(name: "run", scope: !16, file: !16, line: 123, type: !145, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!145 = !DISubroutineType(types: !146)
!146 = !{!5, !5}
!147 = !DILocalVariable(name: "arg", arg: 1, scope: !144, file: !16, line: 123, type: !5)
!148 = !DILocation(line: 123, column: 11, scope: !144)
!149 = !DILocalVariable(name: "tid", scope: !144, file: !16, line: 125, type: !45)
!150 = !DILocation(line: 125, column: 15, scope: !144)
!151 = !DILocation(line: 125, column: 33, scope: !144)
!152 = !DILocation(line: 125, column: 21, scope: !144)
!153 = !DILocalVariable(name: "i", scope: !154, file: !16, line: 129, type: !12)
!154 = distinct !DILexicalBlock(scope: !144, file: !16, line: 129, column: 5)
!155 = !DILocation(line: 129, column: 14, scope: !154)
!156 = !DILocation(line: 129, column: 10, scope: !154)
!157 = !DILocation(line: 129, column: 21, scope: !158)
!158 = distinct !DILexicalBlock(scope: !154, file: !16, line: 129, column: 5)
!159 = !DILocation(line: 129, column: 23, scope: !158)
!160 = !DILocation(line: 129, column: 28, scope: !158)
!161 = !DILocation(line: 129, column: 31, scope: !158)
!162 = !DILocation(line: 0, scope: !158)
!163 = !DILocation(line: 129, column: 5, scope: !154)
!164 = !DILocalVariable(name: "j", scope: !165, file: !16, line: 133, type: !12)
!165 = distinct !DILexicalBlock(scope: !166, file: !16, line: 133, column: 9)
!166 = distinct !DILexicalBlock(scope: !158, file: !16, line: 129, column: 63)
!167 = !DILocation(line: 133, column: 18, scope: !165)
!168 = !DILocation(line: 133, column: 14, scope: !165)
!169 = !DILocation(line: 133, column: 25, scope: !170)
!170 = distinct !DILexicalBlock(scope: !165, file: !16, line: 133, column: 9)
!171 = !DILocation(line: 133, column: 27, scope: !170)
!172 = !DILocation(line: 133, column: 32, scope: !170)
!173 = !DILocation(line: 133, column: 35, scope: !170)
!174 = !DILocation(line: 0, scope: !170)
!175 = !DILocation(line: 133, column: 9, scope: !165)
!176 = !DILocation(line: 134, column: 21, scope: !177)
!177 = distinct !DILexicalBlock(scope: !170, file: !16, line: 133, column: 67)
!178 = !DILocation(line: 134, column: 13, scope: !177)
!179 = !DILocation(line: 135, column: 13, scope: !177)
!180 = !DILocation(line: 136, column: 9, scope: !177)
!181 = !DILocation(line: 133, column: 63, scope: !170)
!182 = !DILocation(line: 133, column: 9, scope: !170)
!183 = distinct !{!183, !175, !184, !122}
!184 = !DILocation(line: 136, column: 9, scope: !165)
!185 = !DILocalVariable(name: "j", scope: !186, file: !16, line: 137, type: !12)
!186 = distinct !DILexicalBlock(scope: !166, file: !16, line: 137, column: 9)
!187 = !DILocation(line: 137, column: 18, scope: !186)
!188 = !DILocation(line: 137, column: 14, scope: !186)
!189 = !DILocation(line: 137, column: 25, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !16, line: 137, column: 9)
!191 = !DILocation(line: 137, column: 27, scope: !190)
!192 = !DILocation(line: 137, column: 32, scope: !190)
!193 = !DILocation(line: 137, column: 35, scope: !190)
!194 = !DILocation(line: 0, scope: !190)
!195 = !DILocation(line: 137, column: 9, scope: !186)
!196 = !DILocation(line: 138, column: 21, scope: !197)
!197 = distinct !DILexicalBlock(scope: !190, file: !16, line: 137, column: 67)
!198 = !DILocation(line: 138, column: 13, scope: !197)
!199 = !DILocation(line: 139, column: 9, scope: !197)
!200 = !DILocation(line: 137, column: 63, scope: !190)
!201 = !DILocation(line: 137, column: 9, scope: !190)
!202 = distinct !{!202, !195, !203, !122}
!203 = !DILocation(line: 139, column: 9, scope: !186)
!204 = !DILocation(line: 140, column: 5, scope: !166)
!205 = !DILocation(line: 129, column: 59, scope: !158)
!206 = !DILocation(line: 129, column: 5, scope: !158)
!207 = distinct !{!207, !163, !208, !122}
!208 = !DILocation(line: 140, column: 5, scope: !154)
!209 = !DILocation(line: 141, column: 5, scope: !144)
!210 = distinct !DISubprogram(name: "acquire", scope: !37, file: !37, line: 18, type: !211, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!211 = !DISubroutineType(types: !212)
!212 = !{null, !45}
!213 = !DILocalVariable(name: "tid", arg: 1, scope: !210, file: !37, line: 18, type: !45)
!214 = !DILocation(line: 18, column: 19, scope: !210)
!215 = !DILocation(line: 20, column: 5, scope: !210)
!216 = !DILocation(line: 20, column: 5, scope: !217)
!217 = distinct !DILexicalBlock(scope: !210, file: !37, line: 20, column: 5)
!218 = !DILocation(line: 20, column: 5, scope: !219)
!219 = distinct !DILexicalBlock(scope: !217, file: !37, line: 20, column: 5)
!220 = !DILocation(line: 20, column: 5, scope: !221)
!221 = distinct !DILexicalBlock(scope: !219, file: !37, line: 20, column: 5)
!222 = !DILocation(line: 21, column: 5, scope: !210)
!223 = !DILocation(line: 22, column: 1, scope: !210)
!224 = distinct !DISubprogram(name: "vmutex_acquire", scope: !39, file: !39, line: 43, type: !225, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!225 = !DISubroutineType(types: !226)
!226 = !{null, !227}
!227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!228 = !DILocalVariable(name: "m", arg: 1, scope: !224, file: !39, line: 43, type: !227)
!229 = !DILocation(line: 43, column: 26, scope: !224)
!230 = !DILocation(line: 45, column: 31, scope: !231)
!231 = distinct !DILexicalBlock(scope: !224, file: !39, line: 45, column: 9)
!232 = !DILocation(line: 45, column: 9, scope: !231)
!233 = !DILocation(line: 45, column: 42, scope: !231)
!234 = !DILocation(line: 45, column: 9, scope: !224)
!235 = !DILocation(line: 46, column: 9, scope: !236)
!236 = distinct !DILexicalBlock(scope: !231, file: !39, line: 45, column: 49)
!237 = !DILocation(line: 49, column: 5, scope: !224)
!238 = !DILocation(line: 49, column: 31, scope: !224)
!239 = !DILocation(line: 49, column: 12, scope: !224)
!240 = !DILocation(line: 49, column: 38, scope: !224)
!241 = !DILocation(line: 50, column: 21, scope: !242)
!242 = distinct !DILexicalBlock(scope: !224, file: !39, line: 49, column: 44)
!243 = !DILocation(line: 50, column: 9, scope: !242)
!244 = distinct !{!244, !237, !245, !122}
!245 = !DILocation(line: 51, column: 5, scope: !224)
!246 = !DILocation(line: 52, column: 1, scope: !224)
!247 = distinct !DISubprogram(name: "release", scope: !37, file: !37, line: 25, type: !211, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!248 = !DILocalVariable(name: "tid", arg: 1, scope: !247, file: !37, line: 25, type: !45)
!249 = !DILocation(line: 25, column: 19, scope: !247)
!250 = !DILocation(line: 27, column: 5, scope: !247)
!251 = !DILocation(line: 27, column: 5, scope: !252)
!252 = distinct !DILexicalBlock(scope: !247, file: !37, line: 27, column: 5)
!253 = !DILocation(line: 27, column: 5, scope: !254)
!254 = distinct !DILexicalBlock(scope: !252, file: !37, line: 27, column: 5)
!255 = !DILocation(line: 27, column: 5, scope: !256)
!256 = distinct !DILexicalBlock(scope: !254, file: !37, line: 27, column: 5)
!257 = !DILocation(line: 28, column: 5, scope: !247)
!258 = !DILocation(line: 29, column: 1, scope: !247)
!259 = distinct !DISubprogram(name: "vmutex_release", scope: !39, file: !39, line: 59, type: !225, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!260 = !DILocalVariable(name: "m", arg: 1, scope: !259, file: !39, line: 59, type: !227)
!261 = !DILocation(line: 59, column: 26, scope: !259)
!262 = !DILocation(line: 61, column: 28, scope: !263)
!263 = distinct !DILexicalBlock(scope: !259, file: !39, line: 61, column: 9)
!264 = !DILocation(line: 61, column: 9, scope: !263)
!265 = !DILocation(line: 61, column: 35, scope: !263)
!266 = !DILocation(line: 61, column: 9, scope: !259)
!267 = !DILocation(line: 62, column: 9, scope: !268)
!268 = distinct !DILexicalBlock(scope: !263, file: !39, line: 61, column: 42)
!269 = !DILocation(line: 64, column: 17, scope: !259)
!270 = !DILocation(line: 64, column: 5, scope: !259)
!271 = !DILocation(line: 65, column: 1, scope: !259)
!272 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !273, file: !273, line: 312, type: !274, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!273 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!274 = !DISubroutineType(types: !275)
!275 = !{!45, !276, !45, !45}
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!277 = !DILocalVariable(name: "a", arg: 1, scope: !272, file: !273, line: 312, type: !276)
!278 = !DILocation(line: 312, column: 36, scope: !272)
!279 = !DILocalVariable(name: "e", arg: 2, scope: !272, file: !273, line: 312, type: !45)
!280 = !DILocation(line: 312, column: 49, scope: !272)
!281 = !DILocalVariable(name: "v", arg: 3, scope: !272, file: !273, line: 312, type: !45)
!282 = !DILocation(line: 312, column: 62, scope: !272)
!283 = !DILocalVariable(name: "oldv", scope: !272, file: !273, line: 314, type: !45)
!284 = !DILocation(line: 314, column: 15, scope: !272)
!285 = !DILocalVariable(name: "tmp", scope: !272, file: !273, line: 315, type: !45)
!286 = !DILocation(line: 315, column: 15, scope: !272)
!287 = !DILocation(line: 326, column: 22, scope: !272)
!288 = !DILocation(line: 326, column: 36, scope: !272)
!289 = !DILocation(line: 326, column: 48, scope: !272)
!290 = !DILocation(line: 326, column: 51, scope: !272)
!291 = !DILocation(line: 316, column: 5, scope: !272)
!292 = !{i64 459511, i64 459545, i64 459560, i64 459593, i64 459627, i64 459647, i64 459689, i64 459718}
!293 = !DILocation(line: 328, column: 12, scope: !272)
!294 = !DILocation(line: 328, column: 5, scope: !272)
!295 = distinct !DISubprogram(name: "vatomic32_xchg_acq", scope: !273, file: !273, line: 45, type: !296, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!296 = !DISubroutineType(types: !297)
!297 = !{!45, !276, !45}
!298 = !DILocalVariable(name: "a", arg: 1, scope: !295, file: !273, line: 45, type: !276)
!299 = !DILocation(line: 45, column: 33, scope: !295)
!300 = !DILocalVariable(name: "v", arg: 2, scope: !295, file: !273, line: 45, type: !45)
!301 = !DILocation(line: 45, column: 46, scope: !295)
!302 = !DILocalVariable(name: "oldv", scope: !295, file: !273, line: 47, type: !45)
!303 = !DILocation(line: 47, column: 15, scope: !295)
!304 = !DILocalVariable(name: "tmp", scope: !295, file: !273, line: 48, type: !45)
!305 = !DILocation(line: 48, column: 15, scope: !295)
!306 = !DILocation(line: 56, column: 22, scope: !295)
!307 = !DILocation(line: 56, column: 34, scope: !295)
!308 = !DILocation(line: 56, column: 37, scope: !295)
!309 = !DILocation(line: 49, column: 5, scope: !295)
!310 = !{i64 451500, i64 451534, i64 451549, i64 451582, i64 451624}
!311 = !DILocation(line: 58, column: 12, scope: !295)
!312 = !DILocation(line: 58, column: 5, scope: !295)
!313 = distinct !DISubprogram(name: "vfutex_wait", scope: !55, file: !55, line: 54, type: !314, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!314 = !DISubroutineType(types: !315)
!315 = !{null, !276, !45}
!316 = !DILocalVariable(name: "m", arg: 1, scope: !313, file: !55, line: 54, type: !276)
!317 = !DILocation(line: 54, column: 26, scope: !313)
!318 = !DILocalVariable(name: "v", arg: 2, scope: !313, file: !55, line: 54, type: !45)
!319 = !DILocation(line: 54, column: 39, scope: !313)
!320 = !DILocalVariable(name: "s", scope: !313, file: !55, line: 56, type: !321)
!321 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!322 = !DILocation(line: 56, column: 10, scope: !313)
!323 = !DILocation(line: 57, column: 34, scope: !313)
!324 = !DILocation(line: 57, column: 54, scope: !313)
!325 = !DILocation(line: 57, column: 14, scope: !313)
!326 = !DILocation(line: 57, column: 12, scope: !313)
!327 = !DILocation(line: 58, column: 9, scope: !328)
!328 = distinct !DILexicalBlock(scope: !313, file: !55, line: 58, column: 9)
!329 = !DILocation(line: 58, column: 11, scope: !328)
!330 = !DILocation(line: 58, column: 17, scope: !328)
!331 = !DILocation(line: 58, column: 20, scope: !328)
!332 = !DILocation(line: 58, column: 26, scope: !328)
!333 = !DILocation(line: 58, column: 9, scope: !313)
!334 = !DILocation(line: 59, column: 9, scope: !335)
!335 = distinct !DILexicalBlock(scope: !328, file: !55, line: 58, column: 37)
!336 = !DILocation(line: 62, column: 9, scope: !337)
!337 = distinct !DILexicalBlock(scope: !313, file: !55, line: 62, column: 9)
!338 = !DILocation(line: 62, column: 11, scope: !337)
!339 = !DILocation(line: 62, column: 17, scope: !337)
!340 = !DILocation(line: 62, column: 20, scope: !337)
!341 = !DILocation(line: 62, column: 26, scope: !337)
!342 = !DILocation(line: 62, column: 9, scope: !313)
!343 = !DILocation(line: 63, column: 9, scope: !344)
!344 = distinct !DILexicalBlock(scope: !337, file: !55, line: 62, column: 37)
!345 = !DILocation(line: 64, column: 9, scope: !344)
!346 = !DILocation(line: 66, column: 1, scope: !313)
!347 = distinct !DISubprogram(name: "_vfutex_call", scope: !55, file: !55, line: 48, type: !348, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!348 = !DISubroutineType(types: !349)
!349 = !{!321, !11, !12, !12}
!350 = !DILocalVariable(name: "uaddr", arg: 1, scope: !347, file: !55, line: 48, type: !11)
!351 = !DILocation(line: 48, column: 19, scope: !347)
!352 = !DILocalVariable(name: "futex_op", arg: 2, scope: !347, file: !55, line: 48, type: !12)
!353 = !DILocation(line: 48, column: 30, scope: !347)
!354 = !DILocalVariable(name: "val", arg: 3, scope: !347, file: !55, line: 48, type: !12)
!355 = !DILocation(line: 48, column: 44, scope: !347)
!356 = !DILocation(line: 50, column: 31, scope: !347)
!357 = !DILocation(line: 50, column: 38, scope: !347)
!358 = !DILocation(line: 50, column: 48, scope: !347)
!359 = !DILocation(line: 50, column: 12, scope: !347)
!360 = !DILocation(line: 50, column: 5, scope: !347)
!361 = distinct !DISubprogram(name: "vatomic32_xchg_rel", scope: !273, file: !273, line: 67, type: !296, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!362 = !DILocalVariable(name: "a", arg: 1, scope: !361, file: !273, line: 67, type: !276)
!363 = !DILocation(line: 67, column: 33, scope: !361)
!364 = !DILocalVariable(name: "v", arg: 2, scope: !361, file: !273, line: 67, type: !45)
!365 = !DILocation(line: 67, column: 46, scope: !361)
!366 = !DILocalVariable(name: "oldv", scope: !361, file: !273, line: 69, type: !45)
!367 = !DILocation(line: 69, column: 15, scope: !361)
!368 = !DILocalVariable(name: "tmp", scope: !361, file: !273, line: 70, type: !45)
!369 = !DILocation(line: 70, column: 15, scope: !361)
!370 = !DILocation(line: 78, column: 22, scope: !361)
!371 = !DILocation(line: 78, column: 34, scope: !361)
!372 = !DILocation(line: 78, column: 37, scope: !361)
!373 = !DILocation(line: 71, column: 5, scope: !361)
!374 = !{i64 452162, i64 452196, i64 452211, i64 452243, i64 452286}
!375 = !DILocation(line: 80, column: 12, scope: !361)
!376 = !DILocation(line: 80, column: 5, scope: !361)
!377 = distinct !DISubprogram(name: "vfutex_wake", scope: !55, file: !55, line: 69, type: !314, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!378 = !DILocalVariable(name: "m", arg: 1, scope: !377, file: !55, line: 69, type: !276)
!379 = !DILocation(line: 69, column: 26, scope: !377)
!380 = !DILocalVariable(name: "nthreads", arg: 2, scope: !377, file: !55, line: 69, type: !45)
!381 = !DILocation(line: 69, column: 39, scope: !377)
!382 = !DILocalVariable(name: "s", scope: !377, file: !55, line: 71, type: !321)
!383 = !DILocation(line: 71, column: 10, scope: !377)
!384 = !DILocation(line: 72, column: 34, scope: !377)
!385 = !DILocation(line: 72, column: 54, scope: !377)
!386 = !DILocation(line: 72, column: 14, scope: !377)
!387 = !DILocation(line: 72, column: 12, scope: !377)
!388 = !DILocation(line: 73, column: 9, scope: !389)
!389 = distinct !DILexicalBlock(scope: !377, file: !55, line: 73, column: 9)
!390 = !DILocation(line: 73, column: 11, scope: !389)
!391 = !DILocation(line: 73, column: 9, scope: !377)
!392 = !DILocation(line: 74, column: 9, scope: !393)
!393 = distinct !DILexicalBlock(scope: !389, file: !55, line: 73, column: 18)
!394 = !DILocation(line: 75, column: 9, scope: !393)
!395 = !DILocation(line: 77, column: 1, scope: !377)
