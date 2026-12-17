Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540511;
	b=BqZcrvjioxbJFpIK3V2A5m3kRMlbTQr86FXE39P56J42XLL27PJnhmISeZEQNmmzNjtT
	 23W+7f4i3Wnt3xcnPn5QT+mMG9eVvyTBQAhOPHes5Nx9TotSMpzTRPvQZBkPLMJYnMc9c
	 JYfitgzRZAXY5VaqoYF9spPREqWyLrGgYFBOZY8/aZSG/0Ek5++BRukss0ZzJ33ceK4LK
	 s7YcmLlxwXxI/GEUWsMjBIxNfTR3RbvF+1EI3afBkMMvDAIL1GgmTGHBUoNRijGKwQIAG
	 fNlc+DxSVYRMizA7/+R8whck1kV3HS5k0saJRVNXXgAICNU4qlTnH9h1MUCoPPuKvMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=8n7Eh2LIrAduIrI/aUwwcujaZD1o8XhoLTsgpz0G5BA=;
	b=QibwqkEsVCXn8DJm3+7ASgfK36ChTxZs9sReldXZC6eQHkVSresSZfEm+s+pTjEeNQgG
	 5IbhBKQSfRqPL8zsL/djvxN2DwQ5UTaFzlPpmCy46UCod7TtIeHCe6rN5Q13tSRV36ScG
	 wWjNQEH+Iyfrdr7CTxUDMF2AuQydScNF1Ny+UYpQNji1YRsV9ABETuTPRSHrYz6MFd4Tq
	 Inh7qicBK1r7wL6wGTjvHvn0UCEacCE+VsPnC/yTZb2zoN7edeosDrAkxvH/x316ux1cY
	 m7c/cpsKqSjX05jj9pOu3GPI2UBpv3z4x48Tzz8Gw1jvOLWZfCjetDGSxPY+k5m3GmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/yXeY9Y";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B38C606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 20:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B38C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/yXeY9Y
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-865e37abe77so794123a34.2
        for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 12:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540510; x=1798145310; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8n7Eh2LIrAduIrI/aUwwcujaZD1o8XhoLTsgpz0G5BA=;
        b=s/yXeY9YMBE44jdXz4E2KL5Lh7PK0Q1M+YIi48EtlfNCFIuCVXnRAH3vq3zHqAtZ3Q
         hvypGmpcBCrQfpK1x/Qz04WrQgusdnZ/sQS1gYuyXWn1F1zapPhJ7JinXdLJaxVkDXVM
         sV/+7PHjMWFsudhcCefm6Bhn5zD8FtOIKP60CvFxlLmfkv3XYW3r6549a6l8y8zYTlcN
         n9kgS5NLmYIqDbaUn3J2v0ERZM3BEx3jVsPe9o3QP9QgrnWT/UIjX9xJXDtkxAhCymYQ
         fdglegPE52KUXYd59bG3xZeToZsXAbBq6kRfB4xWanDUVv29Xmm5SqzvStZ51XRLmh85
         XKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540510; x=1798145310;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8n7Eh2LIrAduIrI/aUwwcujaZD1o8XhoLTsgpz0G5BA=;
        b=rkBtbRaCmOBZ3W2bYwF/hPR0bYh/VwQsrWtNhitA4jLBVXBQEYP+CsWVXnJrtCsPfJ
         +yKqAgGcK3zRFkktuICz1DfzoLjNgCZa56Bzr6jhWGurMRz3KJCXSdLGNdW+CwHYIfMD
         DgriX7/Vl2COgCnEvjrQ4R3PHun+TBjeEGrDKB9OJnXD5Czpk/XLGVr+CkrkitDJTR7d
         mvDQKYFN7yPa1I8w6GAFOHCjVzYAnszAjpwOxab4dTP0gib4H8cIfn3urti8YHMQcIM9
         LeawAC+Iie+lofKlDldr3nN/h6vjISMgsbJjkpj9YAamEvJvjeTI2YO71QpYtcuWC4Hf
         RTAw==
X-Gm-Message-State: AB4q+uHLP0WnWtT/eTpwSUeO18QA5xlADwZJqxkhItzt+RkH2vy4a+L0
	dmQpjVPZzyXLP0z6QJr7skcOojmAYTOqXjmn1MOo/QKgKhXvJlo0m7E=
X-Gm-Gg: AZFdTZfQSvvCf5/kldDk63PkngP6nxXjm8BTjtqlLC4NuVb4L7W70p4THouCcFjVLLm
	vbWPq3RH26Dd+z799eMX/2dwyEedsI6eaxQtNRyL2nmtZ1HxRjEtlL0XjL+FvXxLkzy50IPb/rD
	kjCKHm9GLl36vWwBche3SrajASJxMQeu5gRG4pRKUnrs/b+Sf7safLjZtW1q6IKIiDYn/gyzLRq
	E/Ya8OoJTaqM1NSPNcUOy/M2doHozHLpn4kw9mO6sCdDUmk8nF6PVDd19ybOKsmuedEYaN9YCGF
	8yQWuB6w/HKXA5kK+FfqSm+gsqy6jadjMHmqAeGzxyVzdlU3nMRJhFIWziwDDsJPkzlwB05AjNN
	+T2tERRHzfnsTN0B0L+lTCofgIbEmT0O3sLzmBxkg76hv0Tf/zqbtDKYVepZGckdczA7+cXN+iF
	Xi5SJfMutSj6dV7dKkFZ9BfCbSMWUc74pNIe2s6lPEiTTqF2OOFvi4L1Or/r/eaaO8x8L3IpGcF
	wy6Q8h0MSO58Muc2KDDIncEJzQ4fox6AMSm7CiFHbfkrtbo+Fzljc80dvBwMt1LlBi1Xop02mJC
	BVMyZiM9DPCNyF6n9JOLELMJHD9GiB9f7VXR1QfMWgKimPQbkEdSV8IdH+RcQwuu0J68vJqD5GJ
	7OC27SiA=
X-Received: by 2002:a05:6820:1809:b0:71b:123b:9ab1 with SMTP id 006d021491bc7-725da69e4ecmr2099779eaf.78.1797540510358;
        Thu, 17 Dec 2026 12:48:30 -0800 (PST)
Received: from github.com ([20.59.251.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa146602sm8880144eaf.1.2026.12.17.12.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:48:29 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthew McKeever <matthewmckeever767@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow
 context
Message-ID: <31cac591-aee8-f91c-e409-76b33ce917ea@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 20:48:29 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Matthew,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-loss(4) regression:sched-serverlim =
validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (1 improvements, 75 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/50145352439

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/649867b5a9=
57
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1247152


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
