; ModuleID = 'benchmarks/ck/mcslock.c'
source_filename = "benchmarks/ck/mcslock.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_spinlock_mcs = type { i32, ptr }

@lock = dso_local global ptr null, align 8, !dbg !0
@x = dso_local global i32 0, align 4, !dbg !31
@y = dso_local global i32 0, align 4, !dbg !34
@nodes = dso_local global ptr null, align 8, !dbg !53
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !36
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/mcslock.c\00", align 1, !dbg !42
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !47

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !63 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !67, !DIExpression(), !68)
    #dbg_declare(ptr %3, !69, !DIExpression(), !70)
  %5 = load ptr, ptr %2, align 8, !dbg !71
  %6 = ptrtoint ptr %5 to i64, !dbg !72
  store i64 %6, ptr %3, align 8, !dbg !70
    #dbg_declare(ptr %4, !73, !DIExpression(), !74)
  %7 = load ptr, ptr @nodes, align 8, !dbg !75
  %8 = load i64, ptr %3, align 8, !dbg !76
  %9 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %7, i64 %8, !dbg !75
  store ptr %9, ptr %4, align 8, !dbg !74
  %10 = load ptr, ptr %4, align 8, !dbg !77
  call void @ck_spinlock_mcs_lock(ptr noundef @lock, ptr noundef %10), !dbg !78
  %11 = load i32, ptr @x, align 4, !dbg !79
  %12 = add nsw i32 %11, 1, !dbg !79
  store i32 %12, ptr @x, align 4, !dbg !79
  %13 = load i32, ptr @y, align 4, !dbg !80
  %14 = add nsw i32 %13, 1, !dbg !80
  store i32 %14, ptr @y, align 4, !dbg !80
  %15 = load ptr, ptr %4, align 8, !dbg !81
  call void @ck_spinlock_mcs_unlock(ptr noundef @lock, ptr noundef %15), !dbg !82
  ret ptr null, !dbg !83
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_mcs_lock(ptr noundef %0, ptr noundef %1) #0 !dbg !84 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !88, !DIExpression(), !89)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !90, !DIExpression(), !91)
    #dbg_declare(ptr %5, !92, !DIExpression(), !93)
  %6 = load ptr, ptr %4, align 8, !dbg !94
  %7 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %6, i32 0, i32 0, !dbg !95
  store i32 1, ptr %7, align 8, !dbg !96
  %8 = load ptr, ptr %4, align 8, !dbg !97
  %9 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %8, i32 0, i32 1, !dbg !98
  store ptr null, ptr %9, align 8, !dbg !99
  call void @ck_pr_fence_store_atomic(), !dbg !100
  %10 = load ptr, ptr %3, align 8, !dbg !101
  %11 = load ptr, ptr %4, align 8, !dbg !102
  %12 = call ptr @ck_pr_fas_ptr(ptr noundef %10, ptr noundef %11), !dbg !103
  store ptr %12, ptr %5, align 8, !dbg !104
  %13 = load ptr, ptr %5, align 8, !dbg !105
  %14 = icmp ne ptr %13, null, !dbg !107
  br i1 %14, label %15, label %26, !dbg !108

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 8, !dbg !109
  %17 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %16, i32 0, i32 1, !dbg !109
  %18 = load ptr, ptr %4, align 8, !dbg !109
  call void @ck_pr_md_store_ptr(ptr noundef %17, ptr noundef %18), !dbg !109
  br label %19, !dbg !111

19:                                               ; preds = %24, %15
  %20 = load ptr, ptr %4, align 8, !dbg !112
  %21 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %20, i32 0, i32 0, !dbg !112
  %22 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %21), !dbg !112
  %23 = icmp eq i32 %22, 1, !dbg !113
  br i1 %23, label %24, label %25, !dbg !111

24:                                               ; preds = %19
  call void @ck_pr_stall(), !dbg !114
  br label %19, !dbg !111, !llvm.loop !115

25:                                               ; preds = %19
  br label %26, !dbg !118

26:                                               ; preds = %25, %2
  call void @ck_pr_fence_lock(), !dbg !119
  ret void, !dbg !120
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_mcs_unlock(ptr noundef %0, ptr noundef %1) #0 !dbg !121 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !122, !DIExpression(), !123)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !124, !DIExpression(), !125)
    #dbg_declare(ptr %5, !126, !DIExpression(), !127)
  call void @ck_pr_fence_unlock(), !dbg !128
  %6 = load ptr, ptr %4, align 8, !dbg !129
  %7 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %6, i32 0, i32 1, !dbg !129
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !129
  store ptr %8, ptr %5, align 8, !dbg !130
  %9 = load ptr, ptr %5, align 8, !dbg !131
  %10 = icmp eq ptr %9, null, !dbg !133
  br i1 %10, label %11, label %33, !dbg !134

11:                                               ; preds = %2
  %12 = load ptr, ptr %3, align 8, !dbg !135
  %13 = call ptr @ck_pr_md_load_ptr(ptr noundef %12), !dbg !135
  %14 = load ptr, ptr %4, align 8, !dbg !138
  %15 = icmp eq ptr %13, %14, !dbg !139
  br i1 %15, label %16, label %23, !dbg !140

16:                                               ; preds = %11
  %17 = load ptr, ptr %3, align 8, !dbg !141
  %18 = load ptr, ptr %4, align 8, !dbg !142
  %19 = call zeroext i1 @ck_pr_cas_ptr(ptr noundef %17, ptr noundef %18, ptr noundef null), !dbg !143
  %20 = zext i1 %19 to i32, !dbg !143
  %21 = icmp eq i32 %20, 1, !dbg !144
  br i1 %21, label %22, label %23, !dbg !145

22:                                               ; preds = %16
  br label %36, !dbg !146

23:                                               ; preds = %16, %11
  br label %24, !dbg !148

24:                                               ; preds = %31, %23
  %25 = load ptr, ptr %4, align 8, !dbg !149
  %26 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %25, i32 0, i32 1, !dbg !149
  %27 = call ptr @ck_pr_md_load_ptr(ptr noundef %26), !dbg !149
  store ptr %27, ptr %5, align 8, !dbg !153
  %28 = load ptr, ptr %5, align 8, !dbg !154
  %29 = icmp ne ptr %28, null, !dbg !156
  br i1 %29, label %30, label %31, !dbg !157

30:                                               ; preds = %24
  br label %32, !dbg !158

31:                                               ; preds = %24
  call void @ck_pr_stall(), !dbg !159
  br label %24, !dbg !160, !llvm.loop !161

32:                                               ; preds = %30
  br label %33, !dbg !164

33:                                               ; preds = %32, %2
  %34 = load ptr, ptr %5, align 8, !dbg !165
  %35 = getelementptr inbounds %struct.ck_spinlock_mcs, ptr %34, i32 0, i32 0, !dbg !165
  call void @ck_pr_md_store_uint(ptr noundef %35, i32 noundef zeroext 0), !dbg !165
  br label %36, !dbg !166

36:                                               ; preds = %33, %22
  ret void, !dbg !167
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !168 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !171, !DIExpression(), !177)
    #dbg_declare(ptr %3, !178, !DIExpression(), !179)
  %4 = call noalias ptr @malloc(i64 noundef 16) #6, !dbg !180
  store ptr %4, ptr @nodes, align 8, !dbg !181
  %5 = load ptr, ptr @nodes, align 8, !dbg !182
  %6 = icmp eq ptr %5, null, !dbg !184
  br i1 %6, label %7, label %8, !dbg !185

7:                                                ; preds = %0
  call void @exit(i32 noundef signext 1) #7, !dbg !186
  unreachable, !dbg !186

8:                                                ; preds = %0
  store ptr null, ptr @lock, align 8, !dbg !188
  store i32 0, ptr %3, align 4, !dbg !189
  br label %9, !dbg !191

9:                                                ; preds = %24, %8
  %10 = load i32, ptr %3, align 4, !dbg !192
  %11 = icmp slt i32 %10, 2, !dbg !194
  br i1 %11, label %12, label %27, !dbg !195

12:                                               ; preds = %9
  %13 = load i32, ptr %3, align 4, !dbg !196
  %14 = sext i32 %13 to i64, !dbg !199
  %15 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %14, !dbg !199
  %16 = load i32, ptr %3, align 4, !dbg !200
  %17 = sext i32 %16 to i64, !dbg !201
  %18 = inttoptr i64 %17 to ptr, !dbg !202
  %19 = call signext i32 @pthread_create(ptr noundef %15, ptr noundef null, ptr noundef @run, ptr noundef %18) #8, !dbg !203
  %20 = icmp ne i32 %19, 0, !dbg !204
  br i1 %20, label %21, label %23, !dbg !205

21:                                               ; preds = %12
  %22 = load ptr, ptr @nodes, align 8, !dbg !206
  call void @free(ptr noundef %22) #8, !dbg !208
  call void @exit(i32 noundef signext 1) #7, !dbg !209
  unreachable, !dbg !209

23:                                               ; preds = %12
  br label %24, !dbg !210

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !211
  %26 = add nsw i32 %25, 1, !dbg !211
  store i32 %26, ptr %3, align 4, !dbg !211
  br label %9, !dbg !212, !llvm.loop !213

27:                                               ; preds = %9
  store i32 0, ptr %3, align 4, !dbg !215
  br label %28, !dbg !217

28:                                               ; preds = %41, %27
  %29 = load i32, ptr %3, align 4, !dbg !218
  %30 = icmp slt i32 %29, 2, !dbg !220
  br i1 %30, label %31, label %44, !dbg !221

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !222
  %33 = sext i32 %32 to i64, !dbg !225
  %34 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %33, !dbg !225
  %35 = load i64, ptr %34, align 8, !dbg !225
  %36 = call signext i32 @pthread_join(i64 noundef %35, ptr noundef null), !dbg !226
  %37 = icmp ne i32 %36, 0, !dbg !227
  br i1 %37, label %38, label %40, !dbg !228

38:                                               ; preds = %31
  %39 = load ptr, ptr @nodes, align 8, !dbg !229
  call void @free(ptr noundef %39) #8, !dbg !231
  call void @exit(i32 noundef signext 1) #7, !dbg !232
  unreachable, !dbg !232

40:                                               ; preds = %31
  br label %41, !dbg !233

41:                                               ; preds = %40
  %42 = load i32, ptr %3, align 4, !dbg !234
  %43 = add nsw i32 %42, 1, !dbg !234
  store i32 %43, ptr %3, align 4, !dbg !234
  br label %28, !dbg !235, !llvm.loop !236

44:                                               ; preds = %28
  %45 = load i32, ptr @x, align 4, !dbg !238
  %46 = icmp eq i32 %45, 2, !dbg !238
  br i1 %46, label %47, label %51, !dbg !238

47:                                               ; preds = %44
  %48 = load i32, ptr @y, align 4, !dbg !238
  %49 = icmp eq i32 %48, 2, !dbg !238
  br i1 %49, label %50, label %51, !dbg !241

50:                                               ; preds = %47
  br label %52, !dbg !241

51:                                               ; preds = %47, %44
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef zeroext 63, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !238
  unreachable, !dbg !238

52:                                               ; preds = %50
  %53 = load ptr, ptr @nodes, align 8, !dbg !242
  call void @free(ptr noundef %53) #8, !dbg !243
  ret i32 0, !dbg !244
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #2

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store_atomic() #0 !dbg !245 {
  call void @ck_pr_fence_strict_store_atomic(), !dbg !249
  ret void, !dbg !249
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !250 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !254, !DIExpression(), !255)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !256, !DIExpression(), !255)
    #dbg_declare(ptr %5, !257, !DIExpression(), !255)
  %6 = load ptr, ptr %3, align 8, !dbg !255
  %7 = load ptr, ptr %4, align 8, !dbg !255
  %8 = call ptr asm sideeffect "1:lwarx $0, 0, $1;stwcx. $2, 0, $1;bne- 1b;", "=&r,r,r,~{memory},~{cc}"(ptr %6, ptr %7) #8, !dbg !255, !srcloc !258
  store ptr %8, ptr %5, align 8, !dbg !255
  %9 = load ptr, ptr %5, align 8, !dbg !255
  ret ptr %9, !dbg !255
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !259 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !264, !DIExpression(), !265)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !266, !DIExpression(), !265)
  %5 = load ptr, ptr %3, align 8, !dbg !265
  %6 = load ptr, ptr %4, align 8, !dbg !265
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, ptr %6) #8, !dbg !265, !srcloc !267
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !268 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !271, !DIExpression(), !272)
    #dbg_declare(ptr %3, !273, !DIExpression(), !272)
  %4 = load ptr, ptr %2, align 8, !dbg !272
  %5 = call i32 asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #8, !dbg !272, !srcloc !274
  store i32 %5, ptr %3, align 4, !dbg !272
  %6 = load i32, ptr %3, align 4, !dbg !272
  ret i32 %6, !dbg !272
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !275 {
  call void asm sideeffect "or 1, 1, 1;or 2, 2, 2;", "~{memory}"() #8, !dbg !276, !srcloc !277
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !279 {
  call void @ck_pr_fence_strict_lock(), !dbg !280
  ret void, !dbg !280
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store_atomic() #0 !dbg !281 {
  call void asm sideeffect "sync", "~{memory}"() #8, !dbg !282, !srcloc !283
  ret void, !dbg !282
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !284 {
  call void asm sideeffect "sync", "~{memory}"() #8, !dbg !285, !srcloc !286
  ret void, !dbg !285
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !287 {
  call void @ck_pr_fence_strict_unlock(), !dbg !288
  ret void, !dbg !288
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !289 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
    #dbg_declare(ptr %3, !294, !DIExpression(), !293)
  %4 = load ptr, ptr %2, align 8, !dbg !293
  %5 = call ptr asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #8, !dbg !293, !srcloc !295
  store ptr %5, ptr %3, align 8, !dbg !293
  %6 = load ptr, ptr %3, align 8, !dbg !293
  ret ptr %6, !dbg !293
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_pr_cas_ptr(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !296 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !300, !DIExpression(), !301)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !302, !DIExpression(), !301)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !303, !DIExpression(), !301)
    #dbg_declare(ptr %7, !304, !DIExpression(), !301)
  %8 = load ptr, ptr %4, align 8, !dbg !301
  %9 = load ptr, ptr %6, align 8, !dbg !301
  %10 = load ptr, ptr %5, align 8, !dbg !301
  %11 = call ptr asm sideeffect "1:lwarx $0, 0, $1;cmpw  0, $0, $3;bne-  2f;stwcx. $2, 0, $1;bne-  1b;2:", "=&r,r,r,r,~{memory},~{cc}"(ptr %8, ptr %9, ptr %10) #8, !dbg !301, !srcloc !305
  store ptr %11, ptr %7, align 8, !dbg !301
  %12 = load ptr, ptr %7, align 8, !dbg !301
  %13 = load ptr, ptr %5, align 8, !dbg !301
  %14 = icmp eq ptr %12, %13, !dbg !301
  ret i1 %14, !dbg !301
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef zeroext %1) #0 !dbg !306 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !309, !DIExpression(), !310)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !311, !DIExpression(), !310)
  %5 = load ptr, ptr %3, align 8, !dbg !310
  %6 = load i32, ptr %4, align 4, !dbg !310
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, i32 %6) #8, !dbg !310, !srcloc !312
  ret void, !dbg !310
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !313 {
  call void asm sideeffect "sync", "~{memory}"() #8, !dbg !314, !srcloc !315
  ret void, !dbg !314
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #2 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!55, !56, !57, !58, !59, !60, !61}
!llvm.ident = !{!62}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 10, type: !9, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !30, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4d52312d3fd6710159db4cbd2182b2bc")
!4 = !{!5, !6, !9, !17, !20, !25, !11, !27, !29}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !7, line: 76, baseType: !8)
!7 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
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
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !22, line: 26, baseType: !23)
!22 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !24, line: 42, baseType: !15)
!24 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!28 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!30 = !{!0, !31, !34, !36, !42, !47, !53}
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 13, type: !33, isLocal: false, isDefinition: true)
!33 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 13, type: !33, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 248, elements: !40)
!39 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!40 = !{!41}
!41 = !DISubrange(count: 31)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 192, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 24)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !3, line: 63, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 88, elements: !51)
!50 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !39)
!51 = !{!52}
!52 = !DISubrange(count: 11)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 11, type: !9, isLocal: false, isDefinition: true)
!55 = !{i32 7, !"Dwarf Version", i32 5}
!56 = !{i32 2, !"Debug Info Version", i32 3}
!57 = !{i32 1, !"wchar_size", i32 4}
!58 = !{i32 8, !"PIC Level", i32 2}
!59 = !{i32 7, !"PIE Level", i32 2}
!60 = !{i32 7, !"uwtable", i32 2}
!61 = !{i32 7, !"frame-pointer", i32 2}
!62 = !{!"Debian clang version 19.1.7 (3+b1)"}
!63 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 15, type: !64, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !66)
!64 = !DISubroutineType(types: !65)
!65 = !{!5, !5}
!66 = !{}
!67 = !DILocalVariable(name: "arg", arg: 1, scope: !63, file: !3, line: 15, type: !5)
!68 = !DILocation(line: 15, column: 17, scope: !63)
!69 = !DILocalVariable(name: "tid", scope: !63, file: !3, line: 18, type: !6)
!70 = !DILocation(line: 18, column: 14, scope: !63)
!71 = !DILocation(line: 18, column: 31, scope: !63)
!72 = !DILocation(line: 18, column: 21, scope: !63)
!73 = !DILocalVariable(name: "thread_node", scope: !63, file: !3, line: 20, type: !9)
!74 = !DILocation(line: 20, column: 23, scope: !63)
!75 = !DILocation(line: 20, column: 38, scope: !63)
!76 = !DILocation(line: 20, column: 44, scope: !63)
!77 = !DILocation(line: 22, column: 33, scope: !63)
!78 = !DILocation(line: 22, column: 5, scope: !63)
!79 = !DILocation(line: 24, column: 6, scope: !63)
!80 = !DILocation(line: 25, column: 6, scope: !63)
!81 = !DILocation(line: 27, column: 35, scope: !63)
!82 = !DILocation(line: 27, column: 5, scope: !63)
!83 = !DILocation(line: 29, column: 5, scope: !63)
!84 = distinct !DISubprogram(name: "ck_spinlock_mcs_lock", scope: !10, file: !10, line: 82, type: !85, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !87, !11}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!88 = !DILocalVariable(name: "queue", arg: 1, scope: !84, file: !10, line: 82, type: !87)
!89 = !DILocation(line: 82, column: 47, scope: !84)
!90 = !DILocalVariable(name: "node", arg: 2, scope: !84, file: !10, line: 83, type: !11)
!91 = !DILocation(line: 83, column: 29, scope: !84)
!92 = !DILocalVariable(name: "previous", scope: !84, file: !10, line: 85, type: !11)
!93 = !DILocation(line: 85, column: 26, scope: !84)
!94 = !DILocation(line: 91, column: 2, scope: !84)
!95 = !DILocation(line: 91, column: 8, scope: !84)
!96 = !DILocation(line: 91, column: 15, scope: !84)
!97 = !DILocation(line: 92, column: 2, scope: !84)
!98 = !DILocation(line: 92, column: 8, scope: !84)
!99 = !DILocation(line: 92, column: 13, scope: !84)
!100 = !DILocation(line: 93, column: 2, scope: !84)
!101 = !DILocation(line: 100, column: 27, scope: !84)
!102 = !DILocation(line: 100, column: 34, scope: !84)
!103 = !DILocation(line: 100, column: 13, scope: !84)
!104 = !DILocation(line: 100, column: 11, scope: !84)
!105 = !DILocation(line: 101, column: 6, scope: !106)
!106 = distinct !DILexicalBlock(scope: !84, file: !10, line: 101, column: 6)
!107 = !DILocation(line: 101, column: 15, scope: !106)
!108 = !DILocation(line: 101, column: 6, scope: !84)
!109 = !DILocation(line: 106, column: 3, scope: !110)
!110 = distinct !DILexicalBlock(scope: !106, file: !10, line: 101, column: 24)
!111 = !DILocation(line: 107, column: 3, scope: !110)
!112 = !DILocation(line: 107, column: 10, scope: !110)
!113 = !DILocation(line: 107, column: 41, scope: !110)
!114 = !DILocation(line: 108, column: 4, scope: !110)
!115 = distinct !{!115, !111, !116, !117}
!116 = !DILocation(line: 108, column: 16, scope: !110)
!117 = !{!"llvm.loop.mustprogress"}
!118 = !DILocation(line: 109, column: 2, scope: !110)
!119 = !DILocation(line: 111, column: 2, scope: !84)
!120 = !DILocation(line: 112, column: 2, scope: !84)
!121 = distinct !DISubprogram(name: "ck_spinlock_mcs_unlock", scope: !10, file: !10, line: 116, type: !85, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!122 = !DILocalVariable(name: "queue", arg: 1, scope: !121, file: !10, line: 116, type: !87)
!123 = !DILocation(line: 116, column: 49, scope: !121)
!124 = !DILocalVariable(name: "node", arg: 2, scope: !121, file: !10, line: 117, type: !11)
!125 = !DILocation(line: 117, column: 29, scope: !121)
!126 = !DILocalVariable(name: "next", scope: !121, file: !10, line: 119, type: !11)
!127 = !DILocation(line: 119, column: 26, scope: !121)
!128 = !DILocation(line: 121, column: 2, scope: !121)
!129 = !DILocation(line: 123, column: 9, scope: !121)
!130 = !DILocation(line: 123, column: 7, scope: !121)
!131 = !DILocation(line: 124, column: 6, scope: !132)
!132 = distinct !DILexicalBlock(scope: !121, file: !10, line: 124, column: 6)
!133 = !DILocation(line: 124, column: 11, scope: !132)
!134 = !DILocation(line: 124, column: 6, scope: !121)
!135 = !DILocation(line: 130, column: 7, scope: !136)
!136 = distinct !DILexicalBlock(scope: !137, file: !10, line: 130, column: 7)
!137 = distinct !DILexicalBlock(scope: !132, file: !10, line: 124, column: 20)
!138 = !DILocation(line: 130, column: 32, scope: !136)
!139 = !DILocation(line: 130, column: 29, scope: !136)
!140 = !DILocation(line: 130, column: 37, scope: !136)
!141 = !DILocation(line: 131, column: 21, scope: !136)
!142 = !DILocation(line: 131, column: 28, scope: !136)
!143 = !DILocation(line: 131, column: 7, scope: !136)
!144 = !DILocation(line: 131, column: 40, scope: !136)
!145 = !DILocation(line: 130, column: 7, scope: !137)
!146 = !DILocation(line: 132, column: 4, scope: !147)
!147 = distinct !DILexicalBlock(scope: !136, file: !10, line: 131, column: 49)
!148 = !DILocation(line: 141, column: 3, scope: !137)
!149 = !DILocation(line: 142, column: 11, scope: !150)
!150 = distinct !DILexicalBlock(scope: !151, file: !10, line: 141, column: 12)
!151 = distinct !DILexicalBlock(scope: !152, file: !10, line: 141, column: 3)
!152 = distinct !DILexicalBlock(scope: !137, file: !10, line: 141, column: 3)
!153 = !DILocation(line: 142, column: 9, scope: !150)
!154 = !DILocation(line: 143, column: 8, scope: !155)
!155 = distinct !DILexicalBlock(scope: !150, file: !10, line: 143, column: 8)
!156 = !DILocation(line: 143, column: 13, scope: !155)
!157 = !DILocation(line: 143, column: 8, scope: !150)
!158 = !DILocation(line: 144, column: 5, scope: !155)
!159 = !DILocation(line: 146, column: 4, scope: !150)
!160 = !DILocation(line: 141, column: 3, scope: !151)
!161 = distinct !{!161, !162, !163}
!162 = !DILocation(line: 141, column: 3, scope: !152)
!163 = !DILocation(line: 147, column: 3, scope: !152)
!164 = !DILocation(line: 148, column: 2, scope: !137)
!165 = !DILocation(line: 151, column: 2, scope: !121)
!166 = !DILocation(line: 152, column: 2, scope: !121)
!167 = !DILocation(line: 153, column: 1, scope: !121)
!168 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 32, type: !169, scopeLine: 33, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !66)
!169 = !DISubroutineType(types: !170)
!170 = !{!33}
!171 = !DILocalVariable(name: "threads", scope: !168, file: !3, line: 34, type: !172)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !173, size: 128, elements: !175)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !174, line: 27, baseType: !19)
!174 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!175 = !{!176}
!176 = !DISubrange(count: 2)
!177 = !DILocation(line: 34, column: 15, scope: !168)
!178 = !DILocalVariable(name: "i", scope: !168, file: !3, line: 35, type: !33)
!179 = !DILocation(line: 35, column: 9, scope: !168)
!180 = !DILocation(line: 37, column: 32, scope: !168)
!181 = !DILocation(line: 37, column: 11, scope: !168)
!182 = !DILocation(line: 38, column: 9, scope: !183)
!183 = distinct !DILexicalBlock(scope: !168, file: !3, line: 38, column: 9)
!184 = !DILocation(line: 38, column: 15, scope: !183)
!185 = !DILocation(line: 38, column: 9, scope: !168)
!186 = !DILocation(line: 40, column: 9, scope: !187)
!187 = distinct !DILexicalBlock(scope: !183, file: !3, line: 39, column: 5)
!188 = !DILocation(line: 43, column: 10, scope: !168)
!189 = !DILocation(line: 45, column: 12, scope: !190)
!190 = distinct !DILexicalBlock(scope: !168, file: !3, line: 45, column: 5)
!191 = !DILocation(line: 45, column: 10, scope: !190)
!192 = !DILocation(line: 45, column: 17, scope: !193)
!193 = distinct !DILexicalBlock(scope: !190, file: !3, line: 45, column: 5)
!194 = !DILocation(line: 45, column: 19, scope: !193)
!195 = !DILocation(line: 45, column: 5, scope: !190)
!196 = !DILocation(line: 47, column: 37, scope: !197)
!197 = distinct !DILexicalBlock(scope: !198, file: !3, line: 47, column: 13)
!198 = distinct !DILexicalBlock(scope: !193, file: !3, line: 46, column: 5)
!199 = !DILocation(line: 47, column: 29, scope: !197)
!200 = !DILocation(line: 47, column: 68, scope: !197)
!201 = !DILocation(line: 47, column: 60, scope: !197)
!202 = !DILocation(line: 47, column: 52, scope: !197)
!203 = !DILocation(line: 47, column: 13, scope: !197)
!204 = !DILocation(line: 47, column: 71, scope: !197)
!205 = !DILocation(line: 47, column: 13, scope: !198)
!206 = !DILocation(line: 49, column: 18, scope: !207)
!207 = distinct !DILexicalBlock(scope: !197, file: !3, line: 48, column: 9)
!208 = !DILocation(line: 49, column: 13, scope: !207)
!209 = !DILocation(line: 50, column: 13, scope: !207)
!210 = !DILocation(line: 52, column: 5, scope: !198)
!211 = !DILocation(line: 45, column: 32, scope: !193)
!212 = !DILocation(line: 45, column: 5, scope: !193)
!213 = distinct !{!213, !195, !214, !117}
!214 = !DILocation(line: 52, column: 5, scope: !190)
!215 = !DILocation(line: 54, column: 12, scope: !216)
!216 = distinct !DILexicalBlock(scope: !168, file: !3, line: 54, column: 5)
!217 = !DILocation(line: 54, column: 10, scope: !216)
!218 = !DILocation(line: 54, column: 17, scope: !219)
!219 = distinct !DILexicalBlock(scope: !216, file: !3, line: 54, column: 5)
!220 = !DILocation(line: 54, column: 19, scope: !219)
!221 = !DILocation(line: 54, column: 5, scope: !216)
!222 = !DILocation(line: 56, column: 34, scope: !223)
!223 = distinct !DILexicalBlock(scope: !224, file: !3, line: 56, column: 13)
!224 = distinct !DILexicalBlock(scope: !219, file: !3, line: 55, column: 5)
!225 = !DILocation(line: 56, column: 26, scope: !223)
!226 = !DILocation(line: 56, column: 13, scope: !223)
!227 = !DILocation(line: 56, column: 44, scope: !223)
!228 = !DILocation(line: 56, column: 13, scope: !224)
!229 = !DILocation(line: 58, column: 18, scope: !230)
!230 = distinct !DILexicalBlock(scope: !223, file: !3, line: 57, column: 9)
!231 = !DILocation(line: 58, column: 13, scope: !230)
!232 = !DILocation(line: 59, column: 13, scope: !230)
!233 = !DILocation(line: 61, column: 5, scope: !224)
!234 = !DILocation(line: 54, column: 32, scope: !219)
!235 = !DILocation(line: 54, column: 5, scope: !219)
!236 = distinct !{!236, !221, !237, !117}
!237 = !DILocation(line: 61, column: 5, scope: !216)
!238 = !DILocation(line: 63, column: 5, scope: !239)
!239 = distinct !DILexicalBlock(scope: !240, file: !3, line: 63, column: 5)
!240 = distinct !DILexicalBlock(scope: !168, file: !3, line: 63, column: 5)
!241 = !DILocation(line: 63, column: 5, scope: !240)
!242 = !DILocation(line: 65, column: 10, scope: !168)
!243 = !DILocation(line: 65, column: 5, scope: !168)
!244 = !DILocation(line: 67, column: 5, scope: !168)
!245 = distinct !DISubprogram(name: "ck_pr_fence_store_atomic", scope: !246, file: !246, line: 112, type: !247, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!246 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!247 = !DISubroutineType(types: !248)
!248 = !{null}
!249 = !DILocation(line: 112, column: 1, scope: !245)
!250 = distinct !DISubprogram(name: "ck_pr_fas_ptr", scope: !251, file: !251, line: 214, type: !252, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!251 = !DIFile(filename: "ck/include/gcc/ppc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fa9350cbb5c8cc386a29ef93d7cb3fc7")
!252 = !DISubroutineType(types: !253)
!253 = !{!5, !5, !5}
!254 = !DILocalVariable(name: "target", arg: 1, scope: !250, file: !251, line: 214, type: !5)
!255 = !DILocation(line: 214, column: 1, scope: !250)
!256 = !DILocalVariable(name: "v", arg: 2, scope: !250, file: !251, line: 214, type: !5)
!257 = !DILocalVariable(name: "previous", scope: !250, file: !251, line: 214, type: !5)
!258 = !{i64 2147733042}
!259 = distinct !DISubprogram(name: "ck_pr_md_store_ptr", scope: !251, file: !251, line: 134, type: !260, scopeLine: 134, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!260 = !DISubroutineType(types: !261)
!261 = !{null, !5, !262}
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 64)
!263 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!264 = !DILocalVariable(name: "target", arg: 1, scope: !259, file: !251, line: 134, type: !5)
!265 = !DILocation(line: 134, column: 1, scope: !259)
!266 = !DILocalVariable(name: "v", arg: 2, scope: !259, file: !251, line: 134, type: !262)
!267 = !{i64 2147724845}
!268 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !251, file: !251, line: 115, type: !269, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!269 = !DISubroutineType(types: !270)
!270 = !{!15, !25}
!271 = !DILocalVariable(name: "target", arg: 1, scope: !268, file: !251, line: 115, type: !25)
!272 = !DILocation(line: 115, column: 1, scope: !268)
!273 = !DILocalVariable(name: "r", scope: !268, file: !251, line: 115, type: !15)
!274 = !{i64 2147723389}
!275 = distinct !DISubprogram(name: "ck_pr_stall", scope: !251, file: !251, line: 55, type: !247, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!276 = !DILocation(line: 58, column: 2, scope: !275)
!277 = !{i64 225617}
!278 = !DILocation(line: 60, column: 2, scope: !275)
!279 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !246, file: !246, line: 122, type: !247, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!280 = !DILocation(line: 122, column: 1, scope: !279)
!281 = distinct !DISubprogram(name: "ck_pr_fence_strict_store_atomic", scope: !251, file: !251, line: 79, type: !247, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!282 = !DILocation(line: 79, column: 1, scope: !281)
!283 = !{i64 2147719162}
!284 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !251, file: !251, line: 89, type: !247, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!285 = !DILocation(line: 89, column: 1, scope: !284)
!286 = !{i64 2147721216}
!287 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !246, file: !246, line: 123, type: !247, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!288 = !DILocation(line: 123, column: 1, scope: !287)
!289 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !251, file: !251, line: 108, type: !290, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!290 = !DISubroutineType(types: !291)
!291 = !{!5, !262}
!292 = !DILocalVariable(name: "target", arg: 1, scope: !289, file: !251, line: 108, type: !262)
!293 = !DILocation(line: 108, column: 1, scope: !289)
!294 = !DILocalVariable(name: "r", scope: !289, file: !251, line: 108, type: !5)
!295 = !{i64 2147721754}
!296 = distinct !DISubprogram(name: "ck_pr_cas_ptr", scope: !251, file: !251, line: 188, type: !297, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!297 = !DISubroutineType(types: !298)
!298 = !{!299, !5, !5, !5}
!299 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!300 = !DILocalVariable(name: "target", arg: 1, scope: !296, file: !251, line: 188, type: !5)
!301 = !DILocation(line: 188, column: 1, scope: !296)
!302 = !DILocalVariable(name: "compare", arg: 2, scope: !296, file: !251, line: 188, type: !5)
!303 = !DILocalVariable(name: "set", arg: 3, scope: !296, file: !251, line: 188, type: !5)
!304 = !DILocalVariable(name: "previous", scope: !296, file: !251, line: 188, type: !5)
!305 = !{i64 2147728125}
!306 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !251, file: !251, line: 141, type: !307, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !66)
!307 = !DISubroutineType(types: !308)
!308 = !{null, !29, !15}
!309 = !DILocalVariable(name: "target", arg: 1, scope: !306, file: !251, line: 141, type: !29)
!310 = !DILocation(line: 141, column: 1, scope: !306)
!311 = !DILocalVariable(name: "v", arg: 2, scope: !306, file: !251, line: 141, type: !15)
!312 = !{i64 2147726329}
!313 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !251, file: !251, line: 90, type: !247, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!314 = !DILocation(line: 90, column: 1, scope: !313)
!315 = !{i64 2147721418}
