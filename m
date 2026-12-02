Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217214;
	b=ztrOnAzreNh8+O2pnpFKxN5gZB4YHTFnhVpt9duGphVJyA8bMuJjc9WqD/baZena0f20
	 +7ozqiRtr+YBMtzl9NJY4O3OjjSHsbpbZVq8mEncCn4huOcqF7mfUQuhJjXKipxgta+rW
	 pfK5EWMOGB0Yj5GyUpKJ5CbbpNHH9U3N34oSLYbrvV5F278iK18XPGQg6s+knyKTT1hc3
	 /fyjBJGvrEAx1FhdZNafbrxGFQdms8Af9THY/+q9NA3YgxgK39ghyDDyopuQK690qo3kD
	 xxlf+IVuS/37rmsKA7L2K7pgaVeyrJbWF4ZuMFCUVJX/YVL3KSkyG+KlZydzZhDHxAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=8+acAu/SMUGdkmimJ7QCuhzTrg3/N6AmvUMpDfSw+CA=;
	b=kW7huAJSB3nW931f+est85aG5asUQaa+wSSwDxzh7/ZtSq1mfGrGCGNcmGX+ied9S6xQ
	 H71Nlzpd5+W1PI64F70ucs2OVBo89ZOPGIl2a++fJxTs1ngmXTRq5oydcT2dKWS9wuCCo
	 hK+2jEMNKuIWgm/08U2i6mNacsPvHnwaviZsOcTwKJjK0jvcRSiKpCsW2RyVgD7gtu5j1
	 ddOGL3bJx8Al5dJzZLjl32JzfGS18Ka4eLurJWTUi9GtxCvIJw3GNxkkQVEUmMqoAbXKO
	 m4Xf5hrP1nuiYike4FwRH4q+yo4TrS65GXOAOa6CUtPD02/9/AAcsLYanyf3KXD/0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2+44JcI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F6F606A322
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 13:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F6F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2+44JcI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386cf1041cdso13956248eec.0
        for <mptcp@lists.linux.dev>; Wed, 02 Dec 2026 05:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217213; x=1796822013; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8+acAu/SMUGdkmimJ7QCuhzTrg3/N6AmvUMpDfSw+CA=;
        b=d2+44JcIIUnOlMwBIj939wbqGNUl3onA6tsZFGms33BCiNwdeQCModyDKJ3ZRRAziQ
         kFaUiY4dckfzUpX9Ar/VYgRyIa6EzekIBym2U8PgsFOhMLFl+W0eqKUGRDtg6L0fxPlV
         rYTlXLGZMDc1Qhf/XGkdbXUeK/ArPvDrlpzQxMjYabXs806ffERb/5qrkuh3qHoYhm1g
         ++ZLsfm2aC68am9/0lCUqzvIg1JpCsubyfmoE0Ji8YT9onvcvvPTvXLbCIWaulhNOJTX
         lAbETZPJF2QHILdjq8DnL8K//x2ZnA/2g7iPTJtn7FM0di3vp9DRcc192l27y20fO6WF
         a4YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217213; x=1796822013;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8+acAu/SMUGdkmimJ7QCuhzTrg3/N6AmvUMpDfSw+CA=;
        b=XosuBr8tEmDeaYuYtn3LlWLiLhhRZfSFcc6c1bP47esuLop0jpC7BPBIQxnq0KzzFo
         Sn0Ifdt4PIb3XVbBWcrPOML4Bj+fF1O3kKNvBtSfk1rgF9vKE05JK/s8t+F166SrtFr3
         vP65ABPOKvzwH334n+0YI/+v53ubEmoSiskeJYtj7L8zcmI0l0xe0jlYfEBZz1IRdOIf
         lbFhwaRzyyhTHiLfJbO/7QwhkAPbzqwGCwufVe9WykYg5YuljcxiLHfw/2uvrQ+ty0Jx
         z34HYaOijGuEuXAbKc2a/vPS/JvMnBi+CD/X2A3d8NkuOxaE0j1K+BLXO0gOxe+PW68X
         aMLw==
X-Gm-Message-State: APuU4Z/vSE9mjOjG1X1b07/gdQz+2i2ycsSD3i73Zf7Obg1zy3F9zOnC
	fe76krQUYf2+3bv2BaADoRPj5qz4xbrpf6rf70zUwpMeID321tFkrmE=
X-Gm-Gg: AZFdTZfHC/J1Yngn2nnnTSFY2HUyy7PbTxLfoFlX6vl/Dqsm6ERyEdw5At12Zns5xZr
	9D9fCklpOLf8LLjc/4Gxn/s8IS9Ut8KjMZjzY2oiee3ll+N2m5UzAY37fq1g06azg3Hq24DupkZ
	7tzc4wlBPSqAFx13mv1KjUG3kB+UmSF12RRn20RUhTlxheVmBtLOatShW132XTxMev5+UCUihHR
	3wsIMXJSqtXq/iXmlsDygKKUcmKX2wnO3GWiXnZluAhPm8CQkkPBWYoYPufWE2UXEf+oZUbuXh6
	TgpPfNMM0ynfO/PorsLcvK7cQc1UdQQPcMKR1fFIhU3RdrtLDZ1t0nY0giRM3MWbIxb3czJE3PU
	sZHHFi9jlWyMeeu6u2BNRFXfWgDHcR3g6MfC/fkLdFMbucoYMVdoQNDVjglX/9tYqBSWIZbfBxA
	vJwN7vzuZnon74v5Jvo3aViPhq8Ul7LfRaOIaXyYa5GFh44wJ2j652m5J3FI64JBYW0FNbBMoaG
	KkIL9cd456FZF2gmwBbIVW7+PjKbWl4Q4kUAa9wwvcoKQlCjMaDOHjxp9KkkXwt/e4FNWF/AYHU
	x1yAmaqpuoHJCbhmomqTzBYHMsVAhcbCQPCdVco=
X-Received: by 2002:a05:7301:2108:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-3860b999354mr36006870eec.40.1796217213350;
        Wed, 02 Dec 2026 05:13:33 -0800 (PST)
Received: from github.com ([4.249.21.212])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm132918789eec.21.2026.12.02.05.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:13:32 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com>
References: <20261202120552.1973095-1-kalpan.jani@mpiricsoftware.com>
Subject: Re: [PATCH mptcp-next v8] mptcp: bpf: fix NULL deref and UAF in
 bpf_mptcp_sock_from_subflow()
Message-ID: <440290e9-7885-2750-9876-c5683498d375@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:13:32 +0000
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

Hi Kalpan,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(5) regression:sched-mem-pressur=
e(7) regression:sched-rmem(5) validation:sched-bbr validation:sched-loss(2)=
 =E2=9A=A0=EF=B8=8F  (3 improvements, 61 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/468808=
79747

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/079c44813974
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1229410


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
