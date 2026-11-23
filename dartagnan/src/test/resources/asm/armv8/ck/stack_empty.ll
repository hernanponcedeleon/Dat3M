; ModuleID = 'benchmarks/ck/stack_empty.c'
source_filename = "benchmarks/ck/stack_empty.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_stack = type { ptr, ptr }
%struct.ck_stack_entry = type { ptr }

@stack = dso_local global %struct.ck_stack zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [25 x i8] c"CK_STACK_ISEMPTY(&stack)\00", align 1, !dbg !13
@.str.1 = private unnamed_addr constant [28 x i8] c"benchmarks/ck/stack_empty.c\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !24

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @pusher_fn(ptr noundef %0) #0 !dbg !44 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !48, !DIExpression(), !49)
    #dbg_declare(ptr %3, !50, !DIExpression(), !53)
  store i32 0, ptr %3, align 4, !dbg !53
  br label %5, !dbg !54

5:                                                ; preds = %15, %1
  %6 = load i32, ptr %3, align 4, !dbg !55
  %7 = icmp slt i32 %6, 2, !dbg !57
  br i1 %7, label %8, label %18, !dbg !58

8:                                                ; preds = %5
    #dbg_declare(ptr %4, !59, !DIExpression(), !63)
  %9 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !64
  store ptr %9, ptr %4, align 8, !dbg !63
  %10 = load ptr, ptr %4, align 8, !dbg !65
  %11 = icmp ne ptr %10, null, !dbg !65
  br i1 %11, label %13, label %12, !dbg !67

12:                                               ; preds = %8
  call void @exit(i32 noundef 1) #7, !dbg !68
  unreachable, !dbg !68

13:                                               ; preds = %8
  %14 = load ptr, ptr %4, align 8, !dbg !70
  call void @ck_stack_push_upmc(ptr noundef @stack, ptr noundef %14), !dbg !71
  br label %15, !dbg !72

15:                                               ; preds = %13
  %16 = load i32, ptr %3, align 4, !dbg !73
  %17 = add nsw i32 %16, 1, !dbg !73
  store i32 %17, ptr %3, align 4, !dbg !73
  br label %5, !dbg !74, !llvm.loop !75

18:                                               ; preds = %5
  ret ptr null, !dbg !78
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_stack_push_upmc(ptr noundef %0, ptr noundef %1) #0 !dbg !79 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !83, !DIExpression(), !84)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !85, !DIExpression(), !86)
    #dbg_declare(ptr %5, !87, !DIExpression(), !88)
  %6 = load ptr, ptr %3, align 8, !dbg !89
  %7 = getelementptr inbounds %struct.ck_stack, ptr %6, i32 0, i32 0, !dbg !89
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !89
  store ptr %8, ptr %5, align 8, !dbg !90
  %9 = load ptr, ptr %5, align 8, !dbg !91
  %10 = load ptr, ptr %4, align 8, !dbg !92
  %11 = getelementptr inbounds %struct.ck_stack_entry, ptr %10, i32 0, i32 0, !dbg !93
  store ptr %9, ptr %11, align 8, !dbg !94
  call void @ck_pr_fence_store(), !dbg !95
  br label %12, !dbg !96

12:                                               ; preds = %20, %2
  %13 = load ptr, ptr %3, align 8, !dbg !97
  %14 = getelementptr inbounds %struct.ck_stack, ptr %13, i32 0, i32 0, !dbg !98
  %15 = load ptr, ptr %5, align 8, !dbg !99
  %16 = load ptr, ptr %4, align 8, !dbg !100
  %17 = call i1 @ck_pr_cas_ptr_value(ptr noundef %14, ptr noundef %15, ptr noundef %16, ptr noundef %5), !dbg !101
  %18 = zext i1 %17 to i32, !dbg !101
  %19 = icmp eq i32 %18, 0, !dbg !102
  br i1 %19, label %20, label %24, !dbg !96

20:                                               ; preds = %12
  %21 = load ptr, ptr %5, align 8, !dbg !103
  %22 = load ptr, ptr %4, align 8, !dbg !105
  %23 = getelementptr inbounds %struct.ck_stack_entry, ptr %22, i32 0, i32 0, !dbg !106
  store ptr %21, ptr %23, align 8, !dbg !107
  call void @ck_pr_fence_store(), !dbg !108
  br label %12, !dbg !96, !llvm.loop !109

24:                                               ; preds = %12
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @popper_fn(ptr noundef %0) #0 !dbg !112 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !113, !DIExpression(), !114)
    #dbg_declare(ptr %3, !115, !DIExpression(), !116)
  br label %4, !dbg !117

4:                                                ; preds = %7, %1
  %5 = call ptr @ck_stack_pop_upmc(ptr noundef @stack), !dbg !118
  store ptr %5, ptr %3, align 8, !dbg !119
  %6 = icmp eq ptr %5, null, !dbg !120
  br i1 %6, label %7, label %8, !dbg !117

7:                                                ; preds = %4
  br label %4, !dbg !117, !llvm.loop !121

8:                                                ; preds = %4
  %9 = load ptr, ptr %3, align 8, !dbg !123
  call void @free(ptr noundef %9) #8, !dbg !124
  ret ptr null, !dbg !125
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_stack_pop_upmc(ptr noundef %0) #0 !dbg !126 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !129, !DIExpression(), !130)
    #dbg_declare(ptr %4, !131, !DIExpression(), !132)
    #dbg_declare(ptr %5, !133, !DIExpression(), !134)
  %6 = load ptr, ptr %3, align 8, !dbg !135
  %7 = getelementptr inbounds %struct.ck_stack, ptr %6, i32 0, i32 0, !dbg !135
  %8 = call ptr @ck_pr_md_load_ptr(ptr noundef %7), !dbg !135
  store ptr %8, ptr %4, align 8, !dbg !136
  %9 = load ptr, ptr %4, align 8, !dbg !137
  %10 = icmp eq ptr %9, null, !dbg !139
  br i1 %10, label %11, label %12, !dbg !140

11:                                               ; preds = %1
  store ptr null, ptr %2, align 8, !dbg !141
  br label %34, !dbg !141

12:                                               ; preds = %1
  call void @ck_pr_fence_load(), !dbg !142
  %13 = load ptr, ptr %4, align 8, !dbg !143
  %14 = getelementptr inbounds %struct.ck_stack_entry, ptr %13, i32 0, i32 0, !dbg !144
  %15 = load ptr, ptr %14, align 8, !dbg !144
  store ptr %15, ptr %5, align 8, !dbg !145
  br label %16, !dbg !146

16:                                               ; preds = %28, %12
  %17 = load ptr, ptr %3, align 8, !dbg !147
  %18 = getelementptr inbounds %struct.ck_stack, ptr %17, i32 0, i32 0, !dbg !148
  %19 = load ptr, ptr %4, align 8, !dbg !149
  %20 = load ptr, ptr %5, align 8, !dbg !150
  %21 = call i1 @ck_pr_cas_ptr_value(ptr noundef %18, ptr noundef %19, ptr noundef %20, ptr noundef %4), !dbg !151
  %22 = zext i1 %21 to i32, !dbg !151
  %23 = icmp eq i32 %22, 0, !dbg !152
  br i1 %23, label %24, label %32, !dbg !146

24:                                               ; preds = %16
  %25 = load ptr, ptr %4, align 8, !dbg !153
  %26 = icmp eq ptr %25, null, !dbg !156
  br i1 %26, label %27, label %28, !dbg !157

27:                                               ; preds = %24
  br label %32, !dbg !158

28:                                               ; preds = %24
  call void @ck_pr_fence_load(), !dbg !159
  %29 = load ptr, ptr %4, align 8, !dbg !160
  %30 = getelementptr inbounds %struct.ck_stack_entry, ptr %29, i32 0, i32 0, !dbg !161
  %31 = load ptr, ptr %30, align 8, !dbg !161
  store ptr %31, ptr %5, align 8, !dbg !162
  br label %16, !dbg !146, !llvm.loop !163

32:                                               ; preds = %27, %16
  %33 = load ptr, ptr %4, align 8, !dbg !165
  store ptr %33, ptr %2, align 8, !dbg !166
  br label %34, !dbg !166

34:                                               ; preds = %32, %11
  %35 = load ptr, ptr %2, align 8, !dbg !167
  ret ptr %35, !dbg !167
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !168 {
  %1 = alloca i32, align 4
  %2 = alloca [1 x i64], align 8
  %3 = alloca [2 x i64], align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !171, !DIExpression(), !178)
    #dbg_declare(ptr %3, !179, !DIExpression(), !183)
    #dbg_declare(ptr %4, !184, !DIExpression(), !186)
  store i32 0, ptr %4, align 4, !dbg !186
  br label %8, !dbg !187

8:                                                ; preds = %19, %0
  %9 = load i32, ptr %4, align 4, !dbg !188
  %10 = icmp slt i32 %9, 1, !dbg !190
  br i1 %10, label %11, label %22, !dbg !191

11:                                               ; preds = %8
  %12 = load i32, ptr %4, align 4, !dbg !192
  %13 = sext i32 %12 to i64, !dbg !195
  %14 = getelementptr inbounds [1 x i64], ptr %2, i64 0, i64 %13, !dbg !195
  %15 = call i32 @pthread_create(ptr noundef %14, ptr noundef null, ptr noundef @pusher_fn, ptr noundef null) #8, !dbg !196
  %16 = icmp ne i32 %15, 0, !dbg !197
  br i1 %16, label %17, label %18, !dbg !198

17:                                               ; preds = %11
  store i32 1, ptr %1, align 4, !dbg !199
  br label %69, !dbg !199

18:                                               ; preds = %11
  br label %19, !dbg !201

19:                                               ; preds = %18
  %20 = load i32, ptr %4, align 4, !dbg !202
  %21 = add nsw i32 %20, 1, !dbg !202
  store i32 %21, ptr %4, align 4, !dbg !202
  br label %8, !dbg !203, !llvm.loop !204

22:                                               ; preds = %8
    #dbg_declare(ptr %5, !206, !DIExpression(), !208)
  store i32 0, ptr %5, align 4, !dbg !208
  br label %23, !dbg !209

23:                                               ; preds = %34, %22
  %24 = load i32, ptr %5, align 4, !dbg !210
  %25 = icmp slt i32 %24, 2, !dbg !212
  br i1 %25, label %26, label %37, !dbg !213

26:                                               ; preds = %23
  %27 = load i32, ptr %5, align 4, !dbg !214
  %28 = sext i32 %27 to i64, !dbg !217
  %29 = getelementptr inbounds [2 x i64], ptr %3, i64 0, i64 %28, !dbg !217
  %30 = call i32 @pthread_create(ptr noundef %29, ptr noundef null, ptr noundef @popper_fn, ptr noundef null) #8, !dbg !218
  %31 = icmp ne i32 %30, 0, !dbg !219
  br i1 %31, label %32, label %33, !dbg !220

32:                                               ; preds = %26
  store i32 1, ptr %1, align 4, !dbg !221
  br label %69, !dbg !221

33:                                               ; preds = %26
  br label %34, !dbg !223

34:                                               ; preds = %33
  %35 = load i32, ptr %5, align 4, !dbg !224
  %36 = add nsw i32 %35, 1, !dbg !224
  store i32 %36, ptr %5, align 4, !dbg !224
  br label %23, !dbg !225, !llvm.loop !226

37:                                               ; preds = %23
    #dbg_declare(ptr %6, !228, !DIExpression(), !230)
  store i32 0, ptr %6, align 4, !dbg !230
  br label %38, !dbg !231

38:                                               ; preds = %47, %37
  %39 = load i32, ptr %6, align 4, !dbg !232
  %40 = icmp slt i32 %39, 1, !dbg !234
  br i1 %40, label %41, label %50, !dbg !235

41:                                               ; preds = %38
  %42 = load i32, ptr %6, align 4, !dbg !236
  %43 = sext i32 %42 to i64, !dbg !238
  %44 = getelementptr inbounds [1 x i64], ptr %2, i64 0, i64 %43, !dbg !238
  %45 = load i64, ptr %44, align 8, !dbg !238
  %46 = call i32 @pthread_join(i64 noundef %45, ptr noundef null), !dbg !239
  br label %47, !dbg !240

47:                                               ; preds = %41
  %48 = load i32, ptr %6, align 4, !dbg !241
  %49 = add nsw i32 %48, 1, !dbg !241
  store i32 %49, ptr %6, align 4, !dbg !241
  br label %38, !dbg !242, !llvm.loop !243

50:                                               ; preds = %38
    #dbg_declare(ptr %7, !245, !DIExpression(), !247)
  store i32 0, ptr %7, align 4, !dbg !247
  br label %51, !dbg !248

51:                                               ; preds = %60, %50
  %52 = load i32, ptr %7, align 4, !dbg !249
  %53 = icmp slt i32 %52, 2, !dbg !251
  br i1 %53, label %54, label %63, !dbg !252

54:                                               ; preds = %51
  %55 = load i32, ptr %7, align 4, !dbg !253
  %56 = sext i32 %55 to i64, !dbg !255
  %57 = getelementptr inbounds [2 x i64], ptr %3, i64 0, i64 %56, !dbg !255
  %58 = load i64, ptr %57, align 8, !dbg !255
  %59 = call i32 @pthread_join(i64 noundef %58, ptr noundef null), !dbg !256
  br label %60, !dbg !257

60:                                               ; preds = %54
  %61 = load i32, ptr %7, align 4, !dbg !258
  %62 = add nsw i32 %61, 1, !dbg !258
  store i32 %62, ptr %7, align 4, !dbg !258
  br label %51, !dbg !259, !llvm.loop !260

63:                                               ; preds = %51
  %64 = load ptr, ptr @stack, align 8, !dbg !262
  %65 = icmp eq ptr %64, null, !dbg !262
  br i1 %65, label %66, label %67, !dbg !265

66:                                               ; preds = %63
  br label %68, !dbg !265

67:                                               ; preds = %63
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 71, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !262
  unreachable, !dbg !262

68:                                               ; preds = %66
  store i32 0, ptr %1, align 4, !dbg !266
  br label %69, !dbg !266

69:                                               ; preds = %68, %32, %17
  %70 = load i32, ptr %1, align 4, !dbg !267
  ret i32 %70, !dbg !267
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_md_load_ptr(ptr noundef %0) #0 !dbg !268 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !274, !DIExpression(), !275)
    #dbg_declare(ptr %3, !276, !DIExpression(), !275)
  store i64 0, ptr %3, align 8, !dbg !275
  %4 = load ptr, ptr %2, align 8, !dbg !275
  %5 = call i64 asm sideeffect "ldr $0, [$1]\0A", "=r,r,~{memory}"(ptr %4) #8, !dbg !275, !srcloc !278
  store i64 %5, ptr %3, align 8, !dbg !275
  %6 = load i64, ptr %3, align 8, !dbg !275
  %7 = inttoptr i64 %6 to ptr, !dbg !275
  ret ptr %7, !dbg !275
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store() #0 !dbg !279 {
  call void @ck_pr_fence_strict_store(), !dbg !283
  ret void, !dbg !283
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_ptr_value(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) #0 !dbg !284 {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !289, !DIExpression(), !290)
  store ptr %1, ptr %6, align 8
    #dbg_declare(ptr %6, !291, !DIExpression(), !290)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !292, !DIExpression(), !290)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !293, !DIExpression(), !290)
    #dbg_declare(ptr %9, !294, !DIExpression(), !290)
    #dbg_declare(ptr %10, !295, !DIExpression(), !290)
  %11 = load ptr, ptr %5, align 8, !dbg !290
  %12 = load ptr, ptr %7, align 8, !dbg !290
  %13 = load ptr, ptr %6, align 8, !dbg !290
  %14 = call { ptr, ptr } asm sideeffect "1:\0Aldxr $0, [$2]\0Acmp  $0, $4\0Ab.ne 2f\0Astxr ${1:w}, $3, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %11, ptr %12, ptr %13) #8, !dbg !290, !srcloc !296
  %15 = extractvalue { ptr, ptr } %14, 0, !dbg !290
  %16 = extractvalue { ptr, ptr } %14, 1, !dbg !290
  store ptr %15, ptr %9, align 8, !dbg !290
  store ptr %16, ptr %10, align 8, !dbg !290
  %17 = load ptr, ptr %9, align 8, !dbg !290
  %18 = load ptr, ptr %8, align 8, !dbg !290
  store ptr %17, ptr %18, align 8, !dbg !290
  %19 = load ptr, ptr %9, align 8, !dbg !290
  %20 = load ptr, ptr %6, align 8, !dbg !290
  %21 = icmp eq ptr %19, %20, !dbg !290
  ret i1 %21, !dbg !290
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store() #0 !dbg !297 {
  call void asm sideeffect "dmb ishst", "r,~{memory}"(i32 0) #8, !dbg !298, !srcloc !299
  ret void, !dbg !298
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 !dbg !300 {
  call void @ck_pr_fence_strict_load(), !dbg !301
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 !dbg !302 {
  call void asm sideeffect "dmb ishld", "r,~{memory}"(i32 0) #8, !dbg !303, !srcloc !304
  ret void, !dbg !303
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
!llvm.module.flags = !{!36, !37, !38, !39, !40, !41, !42}
!llvm.ident = !{!43}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "stack", scope: !2, file: !3, line: 16, type: !30, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !12, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/stack_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "99be8c5b41f0b7504e3cdccabae5429a")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_stack_entry", file: !8, line: 35, size: 64, elements: !9)
!8 = !DIFile(filename: "ck/include/ck_stack.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "19674f5fb31e41969a7583ca1d1160b2")
!9 = !{!10}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !7, file: !8, line: 36, baseType: !6, size: 64)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!12 = !{!0, !13, !19, !24}
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(scope: null, file: !3, line: 71, type: !15, isLocal: true, isDefinition: true)
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 200, elements: !17)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !{!18}
!18 = !DISubrange(count: 25)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 71, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 224, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 28)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 71, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 120, elements: !28)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!28 = !{!29}
!29 = !DISubrange(count: 15)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_stack_t", file: !8, line: 44, baseType: !31)
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_stack", file: !8, line: 40, size: 128, elements: !32)
!32 = !{!33, !34}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !31, file: !8, line: 41, baseType: !6, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "generation", scope: !31, file: !8, line: 42, baseType: !35, size: 64, offset: 64)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!36 = !{i32 7, !"Dwarf Version", i32 5}
!37 = !{i32 2, !"Debug Info Version", i32 3}
!38 = !{i32 1, !"wchar_size", i32 4}
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"PIE Level", i32 2}
!41 = !{i32 7, !"uwtable", i32 2}
!42 = !{i32 7, !"frame-pointer", i32 1}
!43 = !{!"Debian clang version 19.1.7 (3+b1)"}
!44 = distinct !DISubprogram(name: "pusher_fn", scope: !3, file: !3, line: 18, type: !45, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !47)
!45 = !DISubroutineType(types: !46)
!46 = !{!5, !5}
!47 = !{}
!48 = !DILocalVariable(name: "arg", arg: 1, scope: !44, file: !3, line: 18, type: !5)
!49 = !DILocation(line: 18, column: 23, scope: !44)
!50 = !DILocalVariable(name: "i", scope: !51, file: !3, line: 20, type: !52)
!51 = distinct !DILexicalBlock(scope: !44, file: !3, line: 20, column: 5)
!52 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!53 = !DILocation(line: 20, column: 14, scope: !51)
!54 = !DILocation(line: 20, column: 10, scope: !51)
!55 = !DILocation(line: 20, column: 21, scope: !56)
!56 = distinct !DILexicalBlock(scope: !51, file: !3, line: 20, column: 5)
!57 = !DILocation(line: 20, column: 23, scope: !56)
!58 = !DILocation(line: 20, column: 5, scope: !51)
!59 = !DILocalVariable(name: "entry", scope: !60, file: !3, line: 22, type: !61)
!60 = distinct !DILexicalBlock(scope: !56, file: !3, line: 21, column: 5)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_stack_entry_t", file: !8, line: 38, baseType: !7)
!63 = !DILocation(line: 22, column: 27, scope: !60)
!64 = !DILocation(line: 22, column: 35, scope: !60)
!65 = !DILocation(line: 23, column: 14, scope: !66)
!66 = distinct !DILexicalBlock(scope: !60, file: !3, line: 23, column: 13)
!67 = !DILocation(line: 23, column: 13, scope: !60)
!68 = !DILocation(line: 25, column: 13, scope: !69)
!69 = distinct !DILexicalBlock(scope: !66, file: !3, line: 24, column: 9)
!70 = !DILocation(line: 27, column: 36, scope: !60)
!71 = !DILocation(line: 27, column: 9, scope: !60)
!72 = !DILocation(line: 28, column: 5, scope: !60)
!73 = !DILocation(line: 20, column: 39, scope: !56)
!74 = !DILocation(line: 20, column: 5, scope: !56)
!75 = distinct !{!75, !58, !76, !77}
!76 = !DILocation(line: 28, column: 5, scope: !51)
!77 = !{!"llvm.loop.mustprogress"}
!78 = !DILocation(line: 29, column: 5, scope: !44)
!79 = distinct !DISubprogram(name: "ck_stack_push_upmc", scope: !8, file: !8, line: 54, type: !80, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !47)
!80 = !DISubroutineType(types: !81)
!81 = !{null, !82, !6}
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!83 = !DILocalVariable(name: "target", arg: 1, scope: !79, file: !8, line: 54, type: !82)
!84 = !DILocation(line: 54, column: 37, scope: !79)
!85 = !DILocalVariable(name: "entry", arg: 2, scope: !79, file: !8, line: 54, type: !6)
!86 = !DILocation(line: 54, column: 68, scope: !79)
!87 = !DILocalVariable(name: "stack", scope: !79, file: !8, line: 56, type: !6)
!88 = !DILocation(line: 56, column: 25, scope: !79)
!89 = !DILocation(line: 58, column: 10, scope: !79)
!90 = !DILocation(line: 58, column: 8, scope: !79)
!91 = !DILocation(line: 59, column: 16, scope: !79)
!92 = !DILocation(line: 59, column: 2, scope: !79)
!93 = !DILocation(line: 59, column: 9, scope: !79)
!94 = !DILocation(line: 59, column: 14, scope: !79)
!95 = !DILocation(line: 60, column: 2, scope: !79)
!96 = !DILocation(line: 62, column: 2, scope: !79)
!97 = !DILocation(line: 62, column: 30, scope: !79)
!98 = !DILocation(line: 62, column: 38, scope: !79)
!99 = !DILocation(line: 62, column: 44, scope: !79)
!100 = !DILocation(line: 62, column: 51, scope: !79)
!101 = !DILocation(line: 62, column: 9, scope: !79)
!102 = !DILocation(line: 62, column: 66, scope: !79)
!103 = !DILocation(line: 63, column: 17, scope: !104)
!104 = distinct !DILexicalBlock(scope: !79, file: !8, line: 62, column: 76)
!105 = !DILocation(line: 63, column: 3, scope: !104)
!106 = !DILocation(line: 63, column: 10, scope: !104)
!107 = !DILocation(line: 63, column: 15, scope: !104)
!108 = !DILocation(line: 64, column: 3, scope: !104)
!109 = distinct !{!109, !96, !110, !77}
!110 = !DILocation(line: 65, column: 2, scope: !79)
!111 = !DILocation(line: 67, column: 2, scope: !79)
!112 = distinct !DISubprogram(name: "popper_fn", scope: !3, file: !3, line: 32, type: !45, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !47)
!113 = !DILocalVariable(name: "arg", arg: 1, scope: !112, file: !3, line: 32, type: !5)
!114 = !DILocation(line: 32, column: 23, scope: !112)
!115 = !DILocalVariable(name: "entry", scope: !112, file: !3, line: 34, type: !61)
!116 = !DILocation(line: 34, column: 23, scope: !112)
!117 = !DILocation(line: 35, column: 5, scope: !112)
!118 = !DILocation(line: 35, column: 20, scope: !112)
!119 = !DILocation(line: 35, column: 18, scope: !112)
!120 = !DILocation(line: 35, column: 47, scope: !112)
!121 = distinct !{!121, !117, !122, !77}
!122 = !DILocation(line: 35, column: 55, scope: !112)
!123 = !DILocation(line: 36, column: 10, scope: !112)
!124 = !DILocation(line: 36, column: 5, scope: !112)
!125 = !DILocation(line: 37, column: 5, scope: !112)
!126 = distinct !DISubprogram(name: "ck_stack_pop_upmc", scope: !8, file: !8, line: 96, type: !127, scopeLine: 97, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !47)
!127 = !DISubroutineType(types: !128)
!128 = !{!6, !82}
!129 = !DILocalVariable(name: "target", arg: 1, scope: !126, file: !8, line: 96, type: !82)
!130 = !DILocation(line: 96, column: 36, scope: !126)
!131 = !DILocalVariable(name: "entry", scope: !126, file: !8, line: 98, type: !6)
!132 = !DILocation(line: 98, column: 25, scope: !126)
!133 = !DILocalVariable(name: "next", scope: !126, file: !8, line: 98, type: !6)
!134 = !DILocation(line: 98, column: 33, scope: !126)
!135 = !DILocation(line: 100, column: 10, scope: !126)
!136 = !DILocation(line: 100, column: 8, scope: !126)
!137 = !DILocation(line: 101, column: 6, scope: !138)
!138 = distinct !DILexicalBlock(scope: !126, file: !8, line: 101, column: 6)
!139 = !DILocation(line: 101, column: 12, scope: !138)
!140 = !DILocation(line: 101, column: 6, scope: !126)
!141 = !DILocation(line: 102, column: 3, scope: !138)
!142 = !DILocation(line: 104, column: 2, scope: !126)
!143 = !DILocation(line: 105, column: 9, scope: !126)
!144 = !DILocation(line: 105, column: 16, scope: !126)
!145 = !DILocation(line: 105, column: 7, scope: !126)
!146 = !DILocation(line: 106, column: 2, scope: !126)
!147 = !DILocation(line: 106, column: 30, scope: !126)
!148 = !DILocation(line: 106, column: 38, scope: !126)
!149 = !DILocation(line: 106, column: 44, scope: !126)
!150 = !DILocation(line: 106, column: 51, scope: !126)
!151 = !DILocation(line: 106, column: 9, scope: !126)
!152 = !DILocation(line: 106, column: 65, scope: !126)
!153 = !DILocation(line: 107, column: 7, scope: !154)
!154 = distinct !DILexicalBlock(scope: !155, file: !8, line: 107, column: 7)
!155 = distinct !DILexicalBlock(scope: !126, file: !8, line: 106, column: 75)
!156 = !DILocation(line: 107, column: 13, scope: !154)
!157 = !DILocation(line: 107, column: 7, scope: !155)
!158 = !DILocation(line: 108, column: 4, scope: !154)
!159 = !DILocation(line: 110, column: 3, scope: !155)
!160 = !DILocation(line: 111, column: 10, scope: !155)
!161 = !DILocation(line: 111, column: 17, scope: !155)
!162 = !DILocation(line: 111, column: 8, scope: !155)
!163 = distinct !{!163, !146, !164, !77}
!164 = !DILocation(line: 112, column: 2, scope: !126)
!165 = !DILocation(line: 114, column: 9, scope: !126)
!166 = !DILocation(line: 114, column: 2, scope: !126)
!167 = !DILocation(line: 115, column: 1, scope: !126)
!168 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 40, type: !169, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !47)
!169 = !DISubroutineType(types: !170)
!170 = !{!52}
!171 = !DILocalVariable(name: "pushers", scope: !168, file: !3, line: 42, type: !172)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !173, size: 64, elements: !176)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !174, line: 27, baseType: !175)
!174 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!175 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!176 = !{!177}
!177 = !DISubrange(count: 1)
!178 = !DILocation(line: 42, column: 15, scope: !168)
!179 = !DILocalVariable(name: "poppers", scope: !168, file: !3, line: 43, type: !180)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !173, size: 128, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 2)
!183 = !DILocation(line: 43, column: 15, scope: !168)
!184 = !DILocalVariable(name: "i", scope: !185, file: !3, line: 45, type: !52)
!185 = distinct !DILexicalBlock(scope: !168, file: !3, line: 45, column: 5)
!186 = !DILocation(line: 45, column: 14, scope: !185)
!187 = !DILocation(line: 45, column: 10, scope: !185)
!188 = !DILocation(line: 45, column: 21, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !3, line: 45, column: 5)
!190 = !DILocation(line: 45, column: 23, scope: !189)
!191 = !DILocation(line: 45, column: 5, scope: !185)
!192 = !DILocation(line: 47, column: 37, scope: !193)
!193 = distinct !DILexicalBlock(scope: !194, file: !3, line: 47, column: 13)
!194 = distinct !DILexicalBlock(scope: !189, file: !3, line: 46, column: 5)
!195 = !DILocation(line: 47, column: 29, scope: !193)
!196 = !DILocation(line: 47, column: 13, scope: !193)
!197 = !DILocation(line: 47, column: 64, scope: !193)
!198 = !DILocation(line: 47, column: 13, scope: !194)
!199 = !DILocation(line: 49, column: 13, scope: !200)
!200 = distinct !DILexicalBlock(scope: !193, file: !3, line: 48, column: 9)
!201 = !DILocation(line: 51, column: 5, scope: !194)
!202 = !DILocation(line: 45, column: 39, scope: !189)
!203 = !DILocation(line: 45, column: 5, scope: !189)
!204 = distinct !{!204, !191, !205, !77}
!205 = !DILocation(line: 51, column: 5, scope: !185)
!206 = !DILocalVariable(name: "i", scope: !207, file: !3, line: 53, type: !52)
!207 = distinct !DILexicalBlock(scope: !168, file: !3, line: 53, column: 5)
!208 = !DILocation(line: 53, column: 14, scope: !207)
!209 = !DILocation(line: 53, column: 10, scope: !207)
!210 = !DILocation(line: 53, column: 21, scope: !211)
!211 = distinct !DILexicalBlock(scope: !207, file: !3, line: 53, column: 5)
!212 = !DILocation(line: 53, column: 23, scope: !211)
!213 = !DILocation(line: 53, column: 5, scope: !207)
!214 = !DILocation(line: 55, column: 37, scope: !215)
!215 = distinct !DILexicalBlock(scope: !216, file: !3, line: 55, column: 13)
!216 = distinct !DILexicalBlock(scope: !211, file: !3, line: 54, column: 5)
!217 = !DILocation(line: 55, column: 29, scope: !215)
!218 = !DILocation(line: 55, column: 13, scope: !215)
!219 = !DILocation(line: 55, column: 64, scope: !215)
!220 = !DILocation(line: 55, column: 13, scope: !216)
!221 = !DILocation(line: 57, column: 13, scope: !222)
!222 = distinct !DILexicalBlock(scope: !215, file: !3, line: 56, column: 9)
!223 = !DILocation(line: 59, column: 5, scope: !216)
!224 = !DILocation(line: 53, column: 39, scope: !211)
!225 = !DILocation(line: 53, column: 5, scope: !211)
!226 = distinct !{!226, !213, !227, !77}
!227 = !DILocation(line: 59, column: 5, scope: !207)
!228 = !DILocalVariable(name: "i", scope: !229, file: !3, line: 61, type: !52)
!229 = distinct !DILexicalBlock(scope: !168, file: !3, line: 61, column: 5)
!230 = !DILocation(line: 61, column: 14, scope: !229)
!231 = !DILocation(line: 61, column: 10, scope: !229)
!232 = !DILocation(line: 61, column: 21, scope: !233)
!233 = distinct !DILexicalBlock(scope: !229, file: !3, line: 61, column: 5)
!234 = !DILocation(line: 61, column: 23, scope: !233)
!235 = !DILocation(line: 61, column: 5, scope: !229)
!236 = !DILocation(line: 63, column: 30, scope: !237)
!237 = distinct !DILexicalBlock(scope: !233, file: !3, line: 62, column: 5)
!238 = !DILocation(line: 63, column: 22, scope: !237)
!239 = !DILocation(line: 63, column: 9, scope: !237)
!240 = !DILocation(line: 64, column: 5, scope: !237)
!241 = !DILocation(line: 61, column: 39, scope: !233)
!242 = !DILocation(line: 61, column: 5, scope: !233)
!243 = distinct !{!243, !235, !244, !77}
!244 = !DILocation(line: 64, column: 5, scope: !229)
!245 = !DILocalVariable(name: "i", scope: !246, file: !3, line: 66, type: !52)
!246 = distinct !DILexicalBlock(scope: !168, file: !3, line: 66, column: 5)
!247 = !DILocation(line: 66, column: 14, scope: !246)
!248 = !DILocation(line: 66, column: 10, scope: !246)
!249 = !DILocation(line: 66, column: 21, scope: !250)
!250 = distinct !DILexicalBlock(scope: !246, file: !3, line: 66, column: 5)
!251 = !DILocation(line: 66, column: 23, scope: !250)
!252 = !DILocation(line: 66, column: 5, scope: !246)
!253 = !DILocation(line: 68, column: 30, scope: !254)
!254 = distinct !DILexicalBlock(scope: !250, file: !3, line: 67, column: 5)
!255 = !DILocation(line: 68, column: 22, scope: !254)
!256 = !DILocation(line: 68, column: 9, scope: !254)
!257 = !DILocation(line: 69, column: 5, scope: !254)
!258 = !DILocation(line: 66, column: 39, scope: !250)
!259 = !DILocation(line: 66, column: 5, scope: !250)
!260 = distinct !{!260, !252, !261, !77}
!261 = !DILocation(line: 69, column: 5, scope: !246)
!262 = !DILocation(line: 71, column: 5, scope: !263)
!263 = distinct !DILexicalBlock(scope: !264, file: !3, line: 71, column: 5)
!264 = distinct !DILexicalBlock(scope: !168, file: !3, line: 71, column: 5)
!265 = !DILocation(line: 71, column: 5, scope: !264)
!266 = !DILocation(line: 73, column: 5, scope: !168)
!267 = !DILocation(line: 74, column: 1, scope: !168)
!268 = distinct !DISubprogram(name: "ck_pr_md_load_ptr", scope: !269, file: !269, line: 114, type: !270, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !47)
!269 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!270 = !DISubroutineType(types: !271)
!271 = !{!5, !272}
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 64)
!273 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!274 = !DILocalVariable(name: "target", arg: 1, scope: !268, file: !269, line: 114, type: !272)
!275 = !DILocation(line: 114, column: 1, scope: !268)
!276 = !DILocalVariable(name: "r", scope: !268, file: !269, line: 114, type: !277)
!277 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!278 = !{i64 2147964379}
!279 = distinct !DISubprogram(name: "ck_pr_fence_store", scope: !280, file: !280, line: 117, type: !281, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!280 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!281 = !DISubroutineType(types: !282)
!282 = !{null}
!283 = !DILocation(line: 117, column: 1, scope: !279)
!284 = distinct !DISubprogram(name: "ck_pr_cas_ptr_value", scope: !285, file: !285, line: 144, type: !286, scopeLine: 144, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !47)
!285 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!286 = !DISubroutineType(types: !287)
!287 = !{!288, !5, !5, !5, !5}
!288 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!289 = !DILocalVariable(name: "target", arg: 1, scope: !284, file: !285, line: 144, type: !5)
!290 = !DILocation(line: 144, column: 1, scope: !284)
!291 = !DILocalVariable(name: "compare", arg: 2, scope: !284, file: !285, line: 144, type: !5)
!292 = !DILocalVariable(name: "set", arg: 3, scope: !284, file: !285, line: 144, type: !5)
!293 = !DILocalVariable(name: "value", arg: 4, scope: !284, file: !285, line: 144, type: !5)
!294 = !DILocalVariable(name: "previous", scope: !284, file: !285, line: 144, type: !5)
!295 = !DILocalVariable(name: "tmp", scope: !284, file: !285, line: 144, type: !5)
!296 = !{i64 2147985800, i64 2147985850, i64 2147985917, i64 2147985983, i64 2147986036, i64 2147986108, i64 2147986166}
!297 = distinct !DISubprogram(name: "ck_pr_fence_strict_store", scope: !269, file: !269, line: 73, type: !281, scopeLine: 73, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!298 = !DILocation(line: 73, column: 1, scope: !297)
!299 = !{i64 2147961687}
!300 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !280, file: !280, line: 116, type: !281, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!301 = !DILocation(line: 116, column: 1, scope: !300)
!302 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !269, file: !269, line: 75, type: !281, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!303 = !DILocation(line: 75, column: 1, scope: !302)
!304 = !{i64 2147962214}
