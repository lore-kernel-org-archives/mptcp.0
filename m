Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496366;
	b=0edJR0XqrJP2MFkYbN1aRu84CrxzbZ+dmDo0DEKKe71qzewdr+yv28O/6n+uoNHOnRXG
	 HQ/kEPeOc22MlC5Gt3wl7sWTOTWf/6Hx8q6M8lv8FHoPRNTeDYmrMKv0hR7kDrIcPGoXc
	 4rlUgY5iet2LYMx9qc4OxemuRuT9PSaCl88V8gp4YcdkITkzzV0xiCWkVpbj9+01Gs5kW
	 dNxNtg9V+YH/Qs9WK+Amar2wBOQBiQR5LMn9exLgBeq34q/PY54hjqQo0jwW1j0Y8aXex
	 /nF2RGsChuCuZozjwllFlYGJhoH+bXKsZ78cevYJLZFmXQb+MSpP2wAcXKBfsoNe4ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=inuT85efb4nsqSwsvBNXc7Vem0WCzYw6ol5I+kQiJ+E=;
	b=QUrHjuayt/h2UYoHI8EtY29vtycvIcBLccCDzKfZXwfFkR5mZVKYef/vY/S8YNTEa5Ks
	 QHD1FFq5/LrzhlqpKwH8Q4Ax8OyQsfN+xPZsLfZYr02juL/gV+/ZQxdZNW15HgN7qTw4F
	 XxKkCP3faKYhxvo+3Ni840JTBHbNdEiNZj5EA0ur3WSGvV8/gv8wXc5PjEKSoBSqwuJa0
	 GrqEY54bzdZb+1QZhtlQc8+znxtKxrP8/z6ljkGXFsvAdxT3qfNGLxZjpFQJ2qu5Yhu0v
	 JUdRH2H6logyzq5bzWXDET0jDjPCb7HW3iFC9D51QFoOYiIN2kPcHaLnsPqkXKDxY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGbiteNv;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFB6606A33E
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 18:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFB6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGbiteNv
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f20b304c0so204457685a.3
        for <mptcp@lists.linux.dev>; Sat, 05 Dec 2026 10:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796496365; x=1797101165; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=inuT85efb4nsqSwsvBNXc7Vem0WCzYw6ol5I+kQiJ+E=;
        b=yGbiteNv6aITcgSU1YlRtYGEdGZQ0qMcYGl4U2Vaz5+N68RoO2DN4TmxtE/4n4Dfhb
         xQN6lxuxvC0tPurxbL0C+GXnmGY+eCGV43yTX4w9aMNokJ5QCeMqqZMMOaRiOqxSvQdF
         j9AwOVvA0ip1YlG/8pTBp8+ESsRLq9Cp600Ujnro1t3rCSJfsILtHhfEN4mT/xQhL5VG
         X9/ocnX9jHsUieOIsTQKIN7+xto/Eo0MXMndUSReB69SKoG88iNI7EO0xgWl3o9ku2w2
         FAF/fbOudopfG94YbAsHCq+C7NG16kGu591oeXbF6mE3jR2Esk5nz9piLhLPVZjyovUb
         JmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496365; x=1797101165;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inuT85efb4nsqSwsvBNXc7Vem0WCzYw6ol5I+kQiJ+E=;
        b=MYrTw0I3jlw4L0eUHV8kA0D/Bt2smP6W4qYtGCTnsdUieI1pjmFntKrxFaHZ6L1uO7
         dckTX7HjT9ewhwKuLfhqDpe1cepKYWVxnacThedO2SwbM4kkfIlnTPQOKpLcESYznmOu
         WvuwUA7HYrw8t84AKe/522M6EkH+Cni2KbGupwm3zeepff6LfOy/+M7qgvCjnuirWCOf
         HcFZEvR7qY+x96iDrGz+7lks7Eqa6+uWMnNIuS9lBxgWE+h0fuIlpAqvEyXkh306jVjM
         Lo9oAWZakYvorQ89vYixE3qEFTMMhTCEn9MNC4sdfWih0Hw8ehqeURUVikeBkGpFgETQ
         g31w==
X-Gm-Message-State: AB4q+uGeKoDpu7tJuwQ1deijvn/nbbkE7MboHcNw3asCC5/CYw9gOkRd
	Www7tiyoZxtJFjZ62V6LJphlA5mwCMhVJJHfcvDMiYaSfsJZSOP7Bc8=
X-Gm-Gg: AZFdTZcYmf78cEzCQB37v/l1DnbPSUc/90CGxDHLc9WNdQOepap2RcYEheXhBevjs1t
	xu+49J2nWDaifyDb1lX3olvhWr2Q8x1xEqxEzHj2sTlqTir1fa2WlGxn04BflLGsNpcI/62Jhv8
	uE+S179D4fvHfePoiaw58ULasIvnKI7EKu/b5qJxUbKdqR9ooB1ODd+qqOL6dZd+m+RmTMYcNMY
	btSWE1I1ILAwgjs0AdNyBvqAiIey+gpZoMwBOIgFB7OGMjnPWed0Ls8tFOl/wU11I9Q52Ay74bH
	wC3a5ZFrUXBncEZ1kTS+UqVnyZI+ZiT1vNjVoTWuVhXExB6F8NzbA1uG2qKCFIMOnPXOndljnbk
	k/wBrYmOKUwOZ13uvmVeDU4nd0kS0N54mDGIPHv/ktIHgERLbxohL3UBybrcbbRG8Fov2apehQj
	GXyfTOQtYGSDL9ZDtE9TDlkxZfe3IiQE1J/uaZ6GXJtPFsEkzhdZk74lBdjZIYEMjzRpC3wV3R1
	YWibxSvGV/UfXc372m8X52tf2I8sZ6Fjpe9GRkmXN3Jm99K7PwMKmZTi6FcDxBKN8kT670VC9rC
	Z/D4JrD8bZMtqkwfiz7MoN2k0fPHHsMcFp+mgZCCUAU=
X-Received: by 2002:ad4:5ded:0:b0:921:1e95:2f39 with SMTP id 6a1803df08f44-921e24652afmr93647876d6.28.1796496364628;
        Sat, 05 Dec 2026 10:46:04 -0800 (PST)
Received: from github.com ([128.85.144.100])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm50875836d6.13.2026.12.05.10.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:46:04 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261205172057.53933-2-bestswngs@gmail.com>
References: <20261205172057.53933-2-bestswngs@gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage
 on clone
Message-ID: <6d95fbf3-344a-0416-f982-83da84f8ac7a@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:46:03 +0000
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

Hi Weiming,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_syscalls =E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure regression:sched-bbr(5) =
regression:sched-serverlim validation:sched-loss =E2=9A=A0=EF=B8=8F  (62 =
new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-=
next/actions/runs/47549330415

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/32fd37f05b=
81
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1233008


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
