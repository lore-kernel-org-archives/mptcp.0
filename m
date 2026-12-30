Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666342;
	b=VM7A7Lya8dvCcneEGvzlDraGou5OVb7wdQNU9P+5LfSrlMUdHd1Wz/UH+75+EFKU6xf8
	 nUpo7+z3p5X1KVRiFIr5nnpt/ESFOolZk2DPbCy0/pckR99AKDZBJsoSsodlABi4eRMy+
	 OfP8PsC2XcYMUf07DGh25WiIJtOExEr99sJb2h2Xi2MwmB8clZUS1f18f6dpuGghl0FFi
	 MamZGi18PdY7TNGeOAI2HvLSolsYkUsAmlbbEkWlKqhTYMt+UYQ++Hja26NvjLivGE0jQ
	 FuCwEqyAQLKsF/dIb9GDmuGX6YFt0/Vj1l++Lzrjl18I4u9oZIRBt2aznv35apiqKMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=J5njc3OwpDE+2+3bI5jebnKhZhX7CfTNvi+PzjvnvQQ=;
	b=DUkxF3tCMfj2MWB3IPFNtH/1BgRte68klwL2tNJ61EFazaY8Y+0jd0MDVI2vrBk1L8nk
	 N8CF1OB8IAwXzhgOObkkjbexHow9ManDlCTzqqb+bmd2CYwiWbAuYbQRQAgOqVu6HPBHu
	 jE7cVIAT2GMe42LLscTwUMNcPNy9WB1jxpcxBppWysWeV7tia+Vjyyn3975bGpLam/tVh
	 fVI/SQqUsp7WroPxmpK6JL7IcocmLzXA2oSqDY9SO86oloDv4QeVB4G3Vt70z98ShSb5/
	 +4tD5y5RCfyfc2zsvLfw3Kab3A7MI31gvpkm2shp0EW37GLO+oKsketzCLkdFBJcJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D3Gz/YEn";
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D940606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 21:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D940606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3Gz/YEn
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-926556efd5eso95352196d6.2
        for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 13:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666341; x=1799271141; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J5njc3OwpDE+2+3bI5jebnKhZhX7CfTNvi+PzjvnvQQ=;
        b=D3Gz/YEnR5/SCVydUAaucLIALFjtja2P5sZ1qFzchZwVGSacl6q83lTAXw+U0I9WQ1
         Of3JGZfkBUldQXwhim9h2ukbzYNld+Kr2jQl2Fq9Y3XxeDzWwkN/4Wnqx8OxK7LmK8fS
         W+avnd6vzsLCeklABb6TGPsjzdjPaotMfKgpXy6F0nTXmdH0kmuRZh5NjGUHBX/B6uMu
         p48ECd9Am2mLAQhToRvlXwNdXrYzrKyfGv82E/Iu6qGr1S0gOsGj65Jvtq0V6piTTaw4
         2p0uFRSefhkGG93jpE/60TBlh1lSftJbGnTko4rvRdD0qKFIvEJJVsI+fkDFEyqpT1ZV
         D4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666341; x=1799271141;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5njc3OwpDE+2+3bI5jebnKhZhX7CfTNvi+PzjvnvQQ=;
        b=tDvATyv7Ntud6wdmrEoFDqltK12blHfzbsy6NqVhEoqk+Xqdyq8HYEb7BxCP1AOPfK
         nXO+1r4HBaNuh+PN4cOTjCcqUIEEfezuBkwxvW6MELFG2DJEpmeeSVYOdobI5Weaf4Bj
         gqOBis+HNtV0fPOzqWpQ3svPSEQKomXq5WcWLQq5XtC8c3WuKfyRERZby2MC/Q5PHzFL
         eLM2fO8mRRhaGRTaq5GnmSqNBYH7ucaeUExrEZqpFSSRZ7CPSiBi4KQcjDffG1m0aCn1
         BOAoeIBZ8r4yLFNHOdBS3w+/5B0KVwCVhUqDKgk8wR5daGOlIgjhWFmntqBdkqvmKJd+
         fscw==
X-Gm-Message-State: AB4q+uF/XUMZEYHxaKnBu8XtwUnhaeiLL+zsx+SqFkPm5KUCFp5pVTts
	9RkTBau16LenXiQt9kizymO2Qh/B4OPoMdt6M/ehDZ9SIL/aU3mRXLM=
X-Gm-Gg: AZFdTZfFKq573ibjCFhx7zTMq631kuhjp1wNNg9gjWr0r0hrmHs4+3CGq2FtvGhLgtS
	MzSKhZceK5PXmHXZ57e+6zpOt++nLG2/+qo2Kgy1ZHGWOTaLsvRUBMPpzaQG83I0+hbhxVoZYaD
	hWZ3UZLU4JYOqS4CD0jzxjGkgFS76ayl6Qb9WKwarC0P6Bjo96EY9vi0oyaMpwBIKcrIntOy5JJ
	nZI8wuKlEQULOgEXdEVWqYhJqgaYY6RnHGXvHrxBaXhKE7iBG/C4paZXNoQVoZyVA9+Nu44A9OV
	kn+xNuKWfNIz3E+/yoKrCasPjLw3EbH7EDW9t8mQO2Boad2VeFgrx932sw/KRTeq4VOr+wSgMgZ
	H4Orgvyt9+f6IS8RuRs7PMkQk0KCX4BbkOoPlPSNzh9TzySFhg8lM14t3+o9JhDnkZWAQ6Hi9EV
	4uQCiSWnm9ZLSlzrtO/3hzk+wXMrsyRGLP6Xgu5L+hNHTdZ8CmtYxM2lRoqnvrsR4MteacUbHfr
	e3X+OS4eA7chgjqfOknrRDUdBbywZ+16NpVdLH0PpHjTunLSDcudWiI/Zip/1MNiJcpZe0F3NQz
	Yu/mtzruSJekf/bj1EazkmZVNKScacOD64nlMK3uD9p/F6XJ9hrolbA/KFSd8Gx8lqd5KJfQoy4
	YsyV2vk88VTZdakGYdlO1Jlfo/k/Klw==
X-Received: by 2002:a05:6214:492:b0:926:7953:fd23 with SMTP id 6a1803df08f44-9267953feb1mr225850636d6.39.1798666341019;
        Wed, 30 Dec 2026 13:32:21 -0800 (PST)
Received: from github.com (ec2-98-89-53-239.compute-1.amazonaws.com. [98.89.53.239])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm287894056d6.42.2026.12.30.13.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:32:20 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: =?UTF-8?Q?Ricardo_B=2E_Marli=C3=A8re?= <ricardo@marliere.net>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>
References:
 <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>
Subject: Re: [PATCH] selftests: mptcp: diag: Wait for all listeners
Message-ID: <a74d18c9-61ef-1e3c-10d5-1beb72cb4f32@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 21:32:20 +0000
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

Hi Ricardo,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bidir(4) regression:sched-rmem =
regression:sched-serverlim(2) validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  =
(7 improvements, 82 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/52835362300

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/8b3456c01fe7
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1257345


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
