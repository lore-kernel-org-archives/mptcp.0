Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647935;
	b=F3bSHnSCmZ19TRI9bcgms8H4XXFtEBW7IAnqwxzyRZ491DF5qSBab7hJViCuyDwGIo46
	 xwn7kNzR9IS6YUAjhNQUherX4yhpHtyXA/8ooI+BqeOddSk7wqwF70nUgASC4X9p1Tg8e
	 nBAxaautZQLXk54Po2lXP5XdN/5WQnkHvcKmQuYwGhRoY416vZfIPJMmqLR2SMCVqfSmU
	 ZVhDMhzEhhu/Q5iD4k14mEoNJs43wxznifMd31105h6p5OmvzcfIRpuTzV0grwWtffAm1
	 Gt0jlHs3QVcLgmgqOEHg/4Z6bmO1G2wlfGq70L22F72x7ah1djw0RHTG6uPDuQyljCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=YCBYzCCn9XzHcWHunaQmSkPxXCICesrqGkNjppjZLNw=;
	b=xWCK9pG7k2Jp3H8nv53B5CY4KXG601/B2t0YzW7dbJV2pfWTFIhjPLLJWS7aKEMOpeMA
	 qymXAv/pJ1TyNHruRwSzhiuh61aKvPVq0niBqut8HV8lVbQQQNeM9U7A3V0CSASbaUl9X
	 qeIyDBFIE6QpjibrWoHYIhGEML5QDLBUgnyhEnnBPkcNaTVRSyV+APnMhWUem1lz8DgJV
	 eJboPkwVEpIzX9GTUQJ70pb4NSnXrwEUOa1jkbeHCsMaRRddhlq4Is2PlFWAvYa+jJLji
	 WyA4BTh52n1jR6H7qnVddEEKn/9MkRdGmBS+/WUnfpcrP7ijWeBINPOJ+aF8Quyi6Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQeicxft;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26147606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 16:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQeicxft
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d1f92f073so4066147eec.1
        for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 08:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647934; x=1799252734; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YCBYzCCn9XzHcWHunaQmSkPxXCICesrqGkNjppjZLNw=;
        b=AQeicxftixxVN1OGEccJSY4hLc5QaOl1Zm06+PsqmUWZyXqOSTu/8J1vmPl6TqrJfj
         zeB+fgeFTjExKF+2gXB1zr6Yq6y+U5N7fB+85nApj20aMAODvhoUFP02wTNEyXDI2TqI
         IjK3ufwbCF5bCihH+CMScFZGeT+CDDkPiyXL+4iA3Dt0LUNAErRzgGmXr07AMUG3n/aC
         AoAW2/wcAjP++cpbWqu8tC7hNlVW7zC/O/qnxk5xnsLdogbPfftButOmX84n3lHLrcOe
         sGW6Vd459Viqe9I5R3Xz/ua6ZvDUpTVveJEUwfUpmgZF9l/ho7ltNKAmlvTuXUyMmb+m
         J7UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647934; x=1799252734;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCBYzCCn9XzHcWHunaQmSkPxXCICesrqGkNjppjZLNw=;
        b=lWxeKMANSDV26O9ENGpGc15JXPqUQtL8orF3MIeGpRY1OLK99nJynWo7qEsrYMEGWv
         6WpHQmYLufpEzQSPxqqdOzmFAHoMiqMfrXjDbew5JegKsdZwiMMH3VyeIiLaNHRvQIER
         b3bf8Ung66hIQW881F0qHWW96PUonqon0EcWpO5G5BAUhCWl0AQHpNHNLYz0AyM+nHTM
         tFOUucq+2y5/y305wA63hnR6OsUHIa42katOvLzmgBnYU58NzX9w5W+7zlkHfGvShOTL
         yCP4gj2DpkePYVFPhHkoXus1ZC3sPjnrWIGqZ0tIL4O1M7R3nl6EXpGG2DzdhWMChraP
         Lmqg==
X-Gm-Message-State: AB4q+uHeoqAd5Q8AHyFxEHcnJEmkrJmNlqy1jaHnIO6eqCFFG+XOSxyu
	AXnRTCce37yxOgWofXxnUsgAdXA/fAf+IY9XDY1m8mylkzJCrKSm3o+OsUUK
X-Gm-Gg: AZFdTZd9AdR7xurs3FLCqO6kEOix/6i3kJeKN4QJNis5vf5Ty+VJ6M18Oc7E4riRR95
	E0Ano+IB0zz72Qx1iXqGUJWJSw2PdZiGvjLw/8m9qSH6HbYcsGWEiZOa3sR+IsBW2UkVGuBMVfK
	xLmj3hUlz0DQK9af8UA9aEKBxbBkCoMXUVPnjC6vqDMztVMMqGxDNL/2ia5zl2NH4130XXUiMNz
	TUpX6+4mIPIbXoifdCiLgOH7CqkpP2WV63I8oTGZ+YNBg4eHGRrFHAcLMK3usWSWr0QVBWPOKLt
	21gSCvKWeiU8GnPXvi4eOhZiGxfpKwz/UK+paU55qRmxH8vTXMBf+cqTGP93gv1VqVTBHg7Yv4p
	a6UCxeWhjDv2LyRBA+GkihxaRGvtR0g4QCVkLZhvAYIfIWQwQRCp0iakE4MdWHmR90FI2EOYuBA
	XmloSDwf9nnLaAS1daklSYRlKavwRr4vjnGb+C9RY0Vhn8rFp/Kk+/h85uvtCG4biVhuZjoBO4J
	YxnVbBLHKpymNt+c1w/7RG5SvqU/lOXn4OsnyY6rvuUtf75FqhttOKRDxcSLFseX2jORZPE2+Sb
	KtOlGeLL10zbDo5Ofx3/anl4snJpOoqw7c/1qEbLaqLVgRFzxnfAac8JZ8XI
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr30688483eec.4.1798647933839;
        Wed, 30 Dec 2026 08:25:33 -0800 (PST)
Received: from github.com ([57.154.4.170])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm74523629eec.28.2026.12.30.08.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:25:33 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Gang Yan <yangang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261230151358.573405-1-gang.yan@linux.dev>
References: <20261230151358.573405-1-gang.yan@linux.dev>
Subject: Re: [PATCH mptcp-next v2 0/3] mptcp: sched: atomically update
 scheduler sysctl
Message-ID: <53b6edc5-6996-8e7a-e1ec-809ddfa0f05a@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 16:25:32 +0000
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

Hi Gang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure=
 regression:sched-loss(5) regression:sched-mem-pressure(2) =
regression:sched-rmem(3) regression:sched-rr regression:sched-serverlim(3) =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (3 improvements, 82 new outliers =
to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/=
runs/52781602803

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/30ff8b52c431
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1257143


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
