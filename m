Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211577;
	b=BUkeqW6er9wpYwwPmFlGunnuMfsgDeayyjbO7IMe7WNzNf+8pIV1rQHUkZLSBNj6ZEYV
	 IeJniyGsPGizQuMPIp7R32vwW9phV6Dr0Lgw3r0lSeom0oruGNzgrIvhewRqGPtTinSal
	 51d+LNhLF82bWXEUebwxSktZ73jS6uFHRGcQ5avTE1stzCWAJ6KmSt5vh0C98le/1BvyX
	 Pj71ReGtr0RpjVat3qCerQs0cajjrdi9KHZ6ebNn7jZUsYJ0lHX0FsOXtvBVNUHjZarB3
	 wJKIfLHOqhphqdX775uqtHoFLAQA7bOoum9PmCVoZYYkWWsm2//q3uUIOjjTZEml37A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=fVFhV08XOI0YYd+PHT03FCsr+rQoQt7Twb1nB6rfU9Q=;
	b=kxJHHrGGqh17CwvSXoWH5pypJpy7thtIhAHI6KybbWDcaFFDRqiisVcuf82unyWvHHXV
	 HePg6MeSh6fOBrJJ5Fx9eDqA9K5UzsKDKpf//jz50+b/y6VUEYGJRA+I85tLDbfLJqoij
	 /sOqxFjfVcIXrR+nWevw+JXXqQEldTYzzDLiIT/Pi9t4kHTpIkhAe538UWll3+olbas2L
	 Mi+OSEAxYUgpKaCGAIjdFpUvCmGT+vOFEPdD3E2eGuJ4pdL3KMnrIug4phE7pb90AjI2Y
	 a1Dtxtfq9Y/BOASdHWKPSwWucMxQ4b5ips5GKuKwRpSusAoX290JrHOCL56MlH9Ik9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDBwqbt8;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96311606A31A
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 11:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96311606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDBwqbt8
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4f4095a7aso116335177b3.0
        for <mptcp@lists.linux.dev>; Wed, 02 Dec 2026 03:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211576; x=1796816376; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fVFhV08XOI0YYd+PHT03FCsr+rQoQt7Twb1nB6rfU9Q=;
        b=YDBwqbt8rC8Ncv00vUb6khxLfJJx+NG1t3USy3paO6KDJhdO5ZNXZ0zhx3hLOXq7Ex
         2NbRpMtjn/+MMgnt4MAIxlwlZ4z870y9AQqTZ1iTzhMLX/DxI2zAeQpfF59o97f7aAoN
         QFRCrUcT1dX4FhdlfPg6VKeyu+frqjETCRv3BWkytCWduEhAvfPECCH33Pl07VUDduOj
         WxJPoJoBzmS+C5Xd2C9iolBkbfNJxJPbMFXGIY+crsW0WjMrLFVVhqDq/6aqL005mzRU
         BGlawvkX+/6YMZ4OWU2e+M7reSbMtUJUORcRQqfrvVKxP1BHNysjorOgYmjaoYTUXtGt
         ++bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211576; x=1796816376;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVFhV08XOI0YYd+PHT03FCsr+rQoQt7Twb1nB6rfU9Q=;
        b=rstYEn3ATT+bkRA/2Ph7cx2kwuKHlS3vtMYK2VqTpuxI1AmjC4CP4RtBNLQdiymem1
         F/2wEwdQPc1ifndxZcL7Po5UrDDHX4mHgcoXP9V/tBS0WRGPGB2ov2nsPbbzaCk35S2m
         9+zV2qJjxJA1g0hRR+I1Fr/zSQUHa72LTiGS/aZ/vSiwfbFGdbF9EqsBol5jIi+mvm2i
         bSPiGpYuQA5G2+HfooD2jejeL4vy2Xzrq/LVR4qH5ASt/sceNICERIfI2njLXO2dzmd/
         02/PgbfoU1AJreZfHL3/oAJULs48IBHKCnLmF4fOxc5M4dveomInGaOB9BHSMZCNWHLD
         sq9A==
X-Gm-Message-State: APuU4Z93ICc9barFu7+cjUXiG8E7usi+ZsqQXJhtLdtrl2mUSeCoubfg
	trRiaT9HM6+/PsVgCGZm5EMWHxj7OjU/E+tu3nuEPX0JkFB4qcQT45k=
X-Gm-Gg: AZFdTZcSI9PZIZQkxgOmHnVALrHFMXX0118ymPSNt3+x6xE0KXEbjiKfREvqWiAjFmj
	VF8ATtsguSM2NpL1LxhtZUBFna2kt714ezd9QVfCyZ65e519fEErofgMDUnbnlAqO5EyKhCSb0C
	uW6SlFyajaNZ1UwC877aDYOLrmC8AVAPx8FV4dGnY2vv92YMGO3Ih5D+Yk3FY19opPuNaS84JKw
	p+b958Fm/17IpiwQfe4dTrfEJ60P0jPHNLIUYgN4teVCQ4gXDHcL6jf/zP5w1HnyI2uV0JiQm9V
	5qNmKVf5VkxuGXlwFldUFmkhor4XrPAvz1yZq/z8YfLeCnZ2b3DpVFi1rjtDKB7V5uzLBiIc1uu
	v4kVAJRqzEVqQtyvb6Hk7+g3CI+dmWh4wJYDRALZX6dmibmQnnnDmdoRYniLbmQWuwXCy68xRQN
	1JJ04aX2hq19bN1Az8RG4tLi7hmgol9HPFVN7gb/sgBtMcqBFTi22WLvscHkAqTVA6CIDmzBXD8
	HWuf+gLucuMAvIgk+gjx4YSPD/2bAJ8Kep8HSHjHjrsdp83SjGN9oRxhkQPNKlHpvRMnvEsBfox
	dDGisxtTGoVf0qV1CQfttox7V0Tl2Isay/sHlova0Q==
X-Received: by 2002:a05:690c:29a:b0:8b3:361f:5d77 with SMTP id 00721157ae682-8b5204a9ea2mr220081247b3.26.1796211576593;
        Wed, 02 Dec 2026 03:39:36 -0800 (PST)
Received: from github.com ([134.138.54.52])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bc515sm160793967b3.19.2026.12.02.03.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:39:35 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796202728.git.tanggeliang@kylinos.cn>
References: <cover.1796202728.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v30 0/9] Reduce the differences between TCP
 and MPTCP for TLS usage
Message-ID: <14e85f0b-8fcd-0653-85af-b6f51502f108@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:39:35 +0000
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

Hi Paolo,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Critical: Global =
Timeout =E2=9D=8C
- KVM Validation: debug (except selftest_mptcp_join): =
Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): =
Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success=
! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =
=E2=9C=85
- Perf: Unstable: regression:sched-bbr validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (5 improvements, 61 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/468538=
48795

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/c7483f6e15a5
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1229196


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
