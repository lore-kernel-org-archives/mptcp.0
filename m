Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491473;
	b=CiVrvk1M0jybJzblYHOJ2yATKqkx+adqZJLyZWZstpukMFMGpfg+xyfkYBkzAxxtX+R+
	 zEWqir6uMfBcldi9azeDuOgbFAcJrgfDFMkM35dOaLX8IJatRpe+z9E/AaMY79zkAFlr4
	 wp9Uf/QS4LRFI+l2ahGWxHFsSh5L+mvrvWzbAJSTfUeHTekmQVlTlAu8LSXoMdswg6L6g
	 COQPi58VGm+2d8oYbmmdHyg/1YG++LVmDaDGShPrU+s2ev/Lp+HSyJ2SWtz1/8WxXjFFR
	 aZivPGwsrmd+PypkwvTWtNAEAGYl6lh+gdrMuJavhGmspaNwTtvxw//8OfT8a2OX2cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=qBHekXb1RR3GdokYKlzLg0gVXowZQrXQh16NaV5yVvE=;
	b=qzZAokeLhaNpKD2Usf+2org+o049LfdmVF88sic4KbVBM6QEIm3OL2rcsNs74/qkzgJU
	 a7GJr96Smm9kSl2e+0a5flSwHANyESEi+YaXbrndDAy5hrsUChZbzEH7h6daDwtWrBprk
	 eaoWt31mlxzQMqmthZEPWAmxW3O9Ju8glOnS9EI85ELQnHaJWk8ImxOEelLJru/L8YXxl
	 k6HsFDTuImX22MBCRDOrNejm/Dyj85vKoeKbBfu9tGdysaFOHCw26S6AupRZtydfnOCqz
	 y+vRL4IzUsEvw0qmI+jgdDckAF9ByV9TRWcZlh8lJDndngJUzBtxKWOBnBukFS7XVkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eY25zG/W";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA7F606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 20:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY25zG/W
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so2734191b3a.3
        for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 12:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491472; x=1799096272; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qBHekXb1RR3GdokYKlzLg0gVXowZQrXQh16NaV5yVvE=;
        b=eY25zG/WgNTpRt9N3uHUd67bhXtEAfFBm12DiBgczfCPo7UoPXKz21r2u84HR/ZX1Z
         fefHmUJKlumj1/xTr+UTVlmc6wrwJxX4+RVYsbnmal696bsBT46SWx6uBuc2pzBHycmS
         JpGY3lPFQaEXIo3CcuyAMuBa1bKkY76Vh5H1ZHIF3cJYqd9blWhh5DrRKQIjwcIcU2Ld
         KQQsnx8ApiWAKsmlqnBysUAAaUDdewjg02M1KyedkvBRHPAtmOs8pwpIJYR5e6a0/1xk
         pWrFsWVIXJJiuByjQkSefRVMOjWO0AASqjhRg6jT3mK6zzpVgnxNQbYkRXnev1HlAGk5
         Tauw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491472; x=1799096272;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBHekXb1RR3GdokYKlzLg0gVXowZQrXQh16NaV5yVvE=;
        b=iEBKt5vYbTFPPZvHLxOLKW61ZHQCUaen3dof5x9HdWrAfgNXZGV2QrJBW+U2H70++H
         p2ETPxWW6d8SQp3UnigtQsHrCp0He0YlglWIZETxkAS5gptq15GJymIIZ+OrTjK/HW00
         /gaS500a+aGzPN8yd8+h+KZlGLnLGeLyFQ07DwYzRiIMHWOhTIcBXLTi4+z69cnLBUV4
         LCSo6b84DNEiyPkRDqGjQ3IApQb2K87aMIu9nINpzGht00UNbhl+pfJrjcXEC3YJUImQ
         eXmzrRy13kl/b4P0WmaeXBAX+WlLyfG6HzSAdFqJakZziL5961VV4j8gqWyC2mQECkgF
         PFUg==
X-Gm-Message-State: AB4q+uGsK4U1nJp/rYurMh2uDEPc7/5bQv9fz5rO69okeXhPKGfxFy5p
	V83zRkRBxifxQJT87u916iUMC01l+GwJVzN/XpuYZzCNhYPhPnEs9I8E2ThQ
X-Gm-Gg: AZFdTZcBMteGrUugH4+l41mxvykEKh9mMtz8XB4b1mcqtvSx6X8OTglQ6YAd8BYddjY
	T/uJ5xMi0tnukykaScHn7omBwCHiKyoK42wzMLKMV7xGdZpiNhIm8XScSIk0k6YRwDgw9A2ysiG
	sGf6q51M1aWoYZpKII8PEFQriGwkkLOyrPdvfW1arAo79TjVmAGPZPqjhX17C6E+jXhWs+iZ4Er
	BnKihebBjhQxK7l4AtanbGSQxZyeg4BsTZsIyzdAgmop+/z47WvhC6+6po5elvF5t9O4tBYxsRn
	w0Bb1sWMMp5RouqTNsLt70CuxQW/kNAhQqgF9Tmf7vxaUcKWxd/LDRO50U95Wprt6oc8Ttmqs1R
	rP97PLJCggoZpwP74v0EcJeerJGexEQDy1PnbB5pPreK4T/kZHKbfFqsHFrRjvCXfgvlnBZn0dO
	cFoliyFvAqZrpt/+rmkrdsDiyvxccfqx7xLpQhRTp/v1HFIxuTR6lemgZmCksm4PdS3xs4CgEDT
	msChmB4lAkI9vcd9e9g92PppyCbwHsK8t651Ir3cMp2fn8XwiejWh37S87fR7BGgin4mbs1o2c+
	htuqgQn8Le2w4KuIoXUP93cc8Gyrg63qb9s304zsI3gjn0gFmiOwo/S0Qr/FAkzaftt4E9g55xc
	gMGgOiB2LRH7NqelfscHMlHoVYOMLAj3Iz39DhhFs
X-Received: by 2002:a05:6a00:13a3:b0:8f2:4156:3bb1 with SMTP id d2e1a72fcca58-8f274d70d2emr14095479b3a.26.1798491471816;
        Mon, 28 Dec 2026 12:57:51 -0800 (PST)
Received: from github.com (ec2-3-42-157-145.us-west-2.compute.amazonaws.com. [3.42.157.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm21050672b3a.36.2026.12.28.12.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:57:51 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
References:
 <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
Subject: Re: [PATCH mptcp-net v4 00/19] mptcp: misc fixes: extract 1
Message-ID: <a4528206-8997-fd33-5f5c-0afb026bef1c@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 20:57:50 +0000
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
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr(4) =
regression:sched-loss(4) regression:sched-rmem regression:sched-rr(3) =
regression:sched-serverlim(2) validation:sched-loss =E2=9A=A0=EF=B8=8F  (6 =
improvements, 67 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/52370804778

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/28376dd9870a
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1255622


If there are some issues, you =
can reproduce them using the same environment as
the one used by the CI =
thanks to a docker image, e.g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" -w "${PWD}" --privileged --rm -it \
        --pull always mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.=
com/multipath-tcp/mptcp-upstream-virtme-docker


Please note that despite =
all the efforts that have been already done to have a
stable tests suite when executed on a public CI like here, it is possible =
some
reported issues are not due to your modifications. Still, do not =
hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 Core)
