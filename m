Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947425;
	b=o8GBrtIS+Af7jJkfjzxfgLdge3DMsKtt09yjwbSOc0Wtb+aWdYAhoTHz6ShoZcZ0lYvk
	 ypqNVFhW9G3tosOA7Ghkb9K+26/NPBpvRo+PXI/2bShoCABf4D5g+HU73IBEUYv7BWAdf
	 wcGcEFk0tfAptxgnWxPT+JO0DjIAarlbw+EXl2tTz2oUhPs6+HP/+9IP0v0HPqqFKC7W1
	 C55tyY5FH7ja1g7oOCF4H5BJwCk+ge9nbXc8J6Paia8EyE2YqF3pDl/rCZl8ajxnYvkl5
	 hERSxKlH5CrI7pxduSrQ37tlrPVDXA5hDeyyWLwnGZHgKlhMQ7dKIDGuglfwUrdl0Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=pEV6wi3pJYgpV55nVlcSdBEzicUVqVuQp/sZdde+GxU=;
	b=yOmcTHEsx4tN32wLEZjTefTIunvCUeA5eMF8NxndQ+2FZz1mVqTPZScJ5oDsm0RLsvu5
	 K3uq1PDqI3h1/ugi2Ja7WF70MitSdJzCFL+QhhQdeBvwT7diB/VaqVKdaSHA2rzovWXLC
	 Ro9rmJE+q7IN/fQdUHXmLtD7whlAR9SKoIT/UgFUQvgIcROTzVhdXxDaIUVtltHbCZByV
	 hGo2XOC6gLiOJeK5qxm1XATrlysxnmIWbBtA41RmmexUvNUMj6uXl9IsLTTVUdthcu5Vq
	 jH5W6m1rWhIPhQuYizJseq+aLrVUIhAiFCpGttSBPWQ39UpBfck2c17IWzNhxaBDB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMF83ZIn;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D28606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMF83ZIn
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso283913a12.0
        for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 05:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947424; x=1798552224; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pEV6wi3pJYgpV55nVlcSdBEzicUVqVuQp/sZdde+GxU=;
        b=oMF83ZInNk+5Yzbjd9CLuS2m+4QEHVnuyuTXHufMQ9Dv8etbW07vr9Lkwr3LvTVlo0
         JKW2jwIFp3gIL8g4FjR0w+wQdLH5qga8ni+EWfJePr0fL8OSHiI+Xysj18OFeVOZTVaZ
         6biIgJaDKw8TlJBDU0Ff+EHFr7GpJ58Iv1cCGSiumPw0RErUmCumKUd+i8aB5zc7fflJ
         8zze9wozWSAcR76vKGKWpXaTc8elI+3WOb18LT8RgYEiLB3gBrR036pnzrvjGjKO6gNH
         +y5iZIDWJBFwZRszqBnPFnwYtkCxjMnLq1uAJfLvgCy9ZDQGnuz3R577/D51o83/Dbl1
         CEpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947424; x=1798552224;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEV6wi3pJYgpV55nVlcSdBEzicUVqVuQp/sZdde+GxU=;
        b=ckXAVyAQJqlUe7DjS+vbKTjPA6yAAxICxXyu6SD6WuuF6BvXgT2GGLLLJAWLr0PFnq
         GcySrOuWprL+SChKw7JpsBdFfbKya/weGIM6WaKtoGMC2GHllj7+CorrVpaa8gnVB3HD
         zG5U8QDzIyp31LRDlJii4AVGV3uAr8gp9LJf+urcQixYgcr3CWVLP1dfSDWY9qU87o72
         6LS2IoaA5aXxZGwP6YxogRpqcSnWm73XaZ+1r8ivQXq1XexuR4e3JTIoMPsbTx7ES4HZ
         SlXveKNMm3Mj+lSo22FxpyauxWuMM9fcrOMjBdFphPk8w00WHHM3jzdXpL1OKrpJ7jD1
         rTIA==
X-Gm-Message-State: AB4q+uEeA+ypc4f0W/1a1uqvyIHhUktaH5u9Iy4hvjIP/xYN6kg37YV0
	kJ1ZHEveRvWcj8t/Byvmw0q5UBjiAp1acc2OPzeL9O2hxbuvxtAUxNo=
X-Gm-Gg: AZFdTZdIeeFn6NlcS9KibJtIPmCKOSltTllGRRcKPwD8mUqAkWhvl7n5QSDXfPHlBhz
	69npSEw+XWaqe6pMtUMkdpifnMvAtKTE1ZP/ckkoAQ89e91nAYBCatu6lvzOEUxE3tdbqdCkN2z
	8Y6aSHj39OvFTUZY2n/SLIwJI/xaphQOdOzd+W9dCEmOK/EU8O1h+vsmA8DCsZIOUbuDT49P8mF
	X8+qtpqN0ZEZvQOYcI8pZXCr2fMz0TXOr4NKcsXi1xiQzUyrqnByXTpaxt90ngn6gWw8jLbOH6R
	3ImvU50hD0aRHEgo9Emiw64Q/VbzEitM1YWE1RFwOa3mUGFxiQwy/ZziMxjVbUMDcNjLW3FDqLh
	C6i3rogfGziY/zek90PXqwxDg1o8hRCTJ6tuoG7jVw058LdpuZoDQJM7i1DyHujnjq2EMpohDpA
	ZT8Bx4+i2DwRXgFPrQi8jpxN2gNYH9HT/s2vATHF86FLwAYN0UpNJ+5+P9cZlACB4HSQNk9kypI
	TliJ6IBOuRmnXV0KTeHeVqF2q3ylF6OtAJmHnFJxs8hwY89sZws7enWmmEroBqqTyygMkSOzsii
	Qgv2+lML9Tc8MwKGoNtq687cMB/V3vvjTWsyS0XSchTfsvLjt2DCVGywXtx6ERJJ33D3KBqBT1P
	3mk4brQxYJw==
X-Received: by 2002:a05:6a20:c902:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-430d7b5dc1emr2415661637.0.1797947423711;
        Tue, 22 Dec 2026 05:50:23 -0800 (PST)
Received: from github.com ([20.168.128.251])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm8647563a12.11.2026.12.22.05.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:50:23 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Quanye Yang <quanyeyang@proton.me>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
References:
 <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
Subject: Re: [PATCH mptcp-net 00/13] mptcp: misc fixes: extract 1
Message-ID: <e5d44425-d489-6d99-afd4-adea035ae92c@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 13:50:22 +0000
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

Hi Quanye,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Critical: no results from part(s) 4/4 - Unstable: =
regression:sched-bbr(3) regression:sched-clientlim regression:sched-loss(5)=
 regression:sched-mem-pressure(3) regression:sched-rmem(4) =
regression:sched-rr(3) regression:sched-serverlim(2) =
regression:sched-weak-secondary(3) =E2=9D=8C (13 improvements, 56 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/51064311504

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/a7fb4eafe6=
05
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1251302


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
