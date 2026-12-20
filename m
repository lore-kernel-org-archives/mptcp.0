Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771018;
	b=SVxG28Qyuv3r0BSuk1G4uceaUHuZblnjnkRUDpst2KM5b9DBXxZSYVurxgBU26naxGG4
	 NUkKSXv6+fFY1VPWOj/yYnrY+3dSZBxmTCCtKs4ejqIT+konY9+HT54yX0Ay9m71xFhkB
	 u4i6Lfa8Vs4Ivf1a+xt0ojOpJNj7+AB21U3N0ZWl065EaOtuyhJqLrVQiTG5juYTd/7O8
	 0LKNi6GJvJ///wH1+5ZKd52TtIseXGqWfxwhTsZn8DTzd8ZDVyPV20+5eZhqkqZW6bxa1
	 rmyLVNAaN3/Qt4rQh9OKnG455WIBCwKGJrFZiRx/Vg+b3TrADF98+DNPWGkbdx9SvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=74n+vxBDEFWB9TU8B7lfM7FAopYDW9jTL3I7XeRWIgY=;
	b=UsiHb7UQBG4UDjWt2HoRm/ju5HRoZR4dxO2i8k1gx9FeB0R/t4sX4P8O2FuZfCUbNF99
	 vsW44MdpuKOq0SwuepW0yeGkoDDULYTIGpkPjI+D/yO3y4QrXGlZX2ptT/x03FYRY5m0h
	 HZBXB/bXp9Q4ucAw7BVOgLx14qQOVUotk4oNdhV32+lbYtY5EavU4C9VMa+p1zOPr9/E9
	 c4nlAvqsGTFWqvEkyyI+O5pScyrgmsbGTfhbq9ZYW3e2+i8XizFle/MayKbexX41KDJoA
	 UIlMh4cXKOHyJUswxORBHw6hl+12nxwY/NO9lDKXJbP0cyJ90+3uMtByHE3YeclCNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrOvPJeX;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF0B606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 12:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrOvPJeX
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c649bfee7so239442485a.0
        for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 04:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771016; x=1798375816; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=74n+vxBDEFWB9TU8B7lfM7FAopYDW9jTL3I7XeRWIgY=;
        b=YrOvPJeX/Tp5OcIatV1wK0H9d1BVaJUcB2P18AiCUeajT0fduqdYRWlbKLCvr/7ceX
         poM0pCRU+tiMrmp8jDBYbLH7PGO75TAlvSlRPxCXiLbs+jLm6s7wMkQNE/wn3pXMwf1e
         zHT1ur7VKJrjF241nXp0sc9QLfOfQwK+8fk529Bh35veRNGGnJjdwQ+znipSW5qqnGd5
         AZCsW1JBPL6nXkEFUXaqXqcQHaGZSENcE60GYQVlrsUbwZDXRRS4fiyBaj7Cz3uUNT1K
         HEXDehr3JfUEIVPm98oqkr9wCEUGcn1u96v22G+znCJxNGkAJ4iPTjm8duREhjfHW13C
         XSVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771016; x=1798375816;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74n+vxBDEFWB9TU8B7lfM7FAopYDW9jTL3I7XeRWIgY=;
        b=oAqbvtBqdsHG+VAJjxralKpRT/D9KwlzEZQJ0ypX3oCw6uo1gQlhy1GlMS/doC9uJ1
         j8tSg+y89HVi+KebLb3lyUAwy9ZdeJbl+B2Ebg4zK4wsqTYSbb8+0DzpK7yuu/R84XXb
         ZPirgbMQ5XTjGkcxlzKyOZyoz1jq0vFn+874mr7MVWYX8m2TrifLuSDVOFpcKJW5E6it
         x16Xdygeuq3ID2udY7srmLqhflcrTYjfNjPDxQK9NOJ2y2wRRMXl233PSmeudScUjKKD
         JQSddeZLJVQX977eC2yuWOccARmVDuLaB2785lVC9FhaaSUE4Xgb7Ne0E7H4e6ClW0R2
         G01A==
X-Gm-Message-State: AB4q+uE1chEtg7mIXfM7LkYtXEZKCrc3d+qM8zu8Y836bxYCJWyFMscw
	OOnCzxw2hK+63xtUgEpekRvr5m053vtlzBPF0f0p2zUMsazNxd9PTjzLPx/h
X-Gm-Gg: AZFdTZeqFSUw+cUdl/R7VnU2vlT+fGRwNtaQEHtHacRtHVpHPgvRqIaLPAuzWkda3jd
	KI33Bdi2FUiJr7CjGLfJsDr8S+hwMYoAUVpJSX7DfIYRhu8D7YAO3RdSWMr/mcsSBU6oJfZ7gQ2
	uy5UusEq5XR4wkdkQz0Rj99DWtvkuyvVX0gKKwf9TM2s/TAQqODB7//pyuEqJG6S4XLw1rChlHg
	HGHVVXx7BBlY/9fhMY37jl2grM+NkeCqUd/3d5gMaxh8VgNMmOEN0OkapjCszMj5qfRmb0ASleE
	7PR62Pxbe6dliYfS0x2gkihz8FZveCp0vr30HOkm4OAy6wBfNTvgIez4mGQk/B6ZkDhl3yzMpKh
	dyfjWWeU87CLXg74NuueObTVHgaIGRc1EpOfllz/ePiC70sZfxnowmRJEaJ0ZxstvXR8qhjA1bh
	AulSI1lyK0Gc0lHOFCvyYUVIzqoz70hE1y2laVbSJZShUA+xwGQnS0RPJ4bXC+VWlNdwpQkNtco
	dAK5xb9bHFHPzFxHNCBC0k7hAyVRqKryGEPawX69Y2tR68M19ODALyoO+YkgTY/3elry40fjA3w
	mIZNEj1vIS7IIMdamRlPb5isFLCOusj0xiY4QitHFGN1ajSY+iEM024syW+zS0bG
X-Received: by 2002:a05:620a:17a4:b0:954:10e9:d9a1 with SMTP id af79cd13be357-95410e9da76mr24817585a.18.1797771016522;
        Sun, 20 Dec 2026 04:50:16 -0800 (PST)
Received: from github.com ([57.154.217.187])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm334099985a.6.2026.12.20.04.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:50:16 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
Subject: Re: [PATCH mptcp-net mptcp-next v5 0/7] mptcp: reset fully_estab
 after fallback & reject MPJ earlier
Message-ID: <a1086bbd-5610-ea0b-0435-f50c386cb492@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 12:50:15 +0000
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

Hi Matthieu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_mptcp_join =E2=9A=A0=EF=B8=8F=20
- KVM Validation: =
btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: =
btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: =
regression:sched-bbr regression:sched-loss regression:sched-serverlim(2) =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (2 improvements, 137 new outliers=
 to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions=
/runs/50617495872

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/6df10224944f
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1249372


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
