Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958847;
	b=0UhF3FkykEm0OifVlJ6pE6PEveq9tAG11sEmFjyY0uAhaHppqAVkgpz1n6TYzZW/5wAu
	 n44Och5ajya9hwQ9v4yAXxUDUxADd3bslh82dBwJi/Zs+j+izGojQhd8NW1TvYF/u18va
	 WA+rRv3Q6kvsIsLSWvhA4KU9hi8gMoG6mCUlHutek3athJvWxxLyKchqcQKT0KjeWSr71
	 ZjuKzh1opzOOa+Nv+WLwG++zwqg/gqhLVRRfUvHFnpRl6umDmlnY4ocuaHZkdxcDUNjp6
	 gLwnOu5OOVntuNg3WtD+MkyYffOq8vYFq9vulraqH3pnpQ/kUIxmOP62qOcn5hROrPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=eu/RK4vxg6lCQQ25hyy6nwJ4U6hfw3O4VZvULI5YOVw=;
	b=X6vsuzMWtMN2yotfdNHLiLdYBnQHIF9zgPdJ+yVNNKBgROBFm6tTJyRrs+UaRIz0rC0w
	 YEjTaduz0DP2miAv6L7hT3emmrw5DkP1BSLNvgVZ16poia3oMw+h42Dx/+PCBeMad5SvM
	 JLu9Wfc/HEJ1SatLnMVpc9gpRhkOxBggdLWFQH5tEnQ03c9stBsQ84hykoMnB/3+TFVGO
	 q/MVgaYxTj3kSoHwupK30BDIOv9L7NhQtoGdNm+0i2FeiyD3Ds1p2v1srXwVe6yhmcSAW
	 D1X0Rmtm9Z9UJla/6DAiO/aFDINXgoA1IKAUuSYVctBxlG0/vbRE5dA3Q3elrtQY9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZoMxNKa;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579F5606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 17:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZoMxNKa
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-866668b9765so476441a34.3
        for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958846; x=1798563646; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eu/RK4vxg6lCQQ25hyy6nwJ4U6hfw3O4VZvULI5YOVw=;
        b=QZoMxNKasCnem0Vb9Zq7si0wwt1naQB1bplC1tzoZEpy7ZiWI1jNhLC84EKCRWIOS7
         DGiqNyjWT5fPU7Q55/66lHTTXB7raJD933cjjNZLULzFkQQ6HPviBXhAEjD1u8I99Fjm
         aP1kVNxXVlW8ew0bVra3Tq+YE0uneFExYs2rqMFHBbmrS5IzsuflqNPOSsOrI5wTKdtp
         du45l5lxNsYo5pNLwVMGHobxmiY8B/ac9GAb+YxKg342hUt4t2kNEMRoBmVsXSUoecqD
         g7weDgn+OfavZMKp7LhCMw0WALTYXdM+KbbYaooishqE9cmFNVx+/qNIdgVHKc+9HTEq
         j/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958846; x=1798563646;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eu/RK4vxg6lCQQ25hyy6nwJ4U6hfw3O4VZvULI5YOVw=;
        b=d/T8HvAHNPHj0gNLCprqIuqYPFTdXVPDY2a7HcKiQwe5dtI3Z5lJPuwRzLTQ9Ru+Hi
         WWMasAmv+wUJtUW825ehZuckDZ/qIst0WhXX2qAwyzqH2K/AihKtaMRImJ5XjQy8omad
         MgcvlsAEqWVYZcyjUeOdekYn+98Pcdj86kqBDlnAJZu1KRO4aIAXF+4eC2za/Pwpzn7R
         rNCxGxKJIeDeChCpE5rJF7hKE+Dfg8Tn0bNb2Vl0+eN8ChNibgmnyjc0RAfY50penQaf
         yfISyM2PV2scyIlRxN+0nsOLZRQyK9mDh2wlZbvYRtWWTnsGx35vDDLj9kl1mEXaab8d
         Fl0Q==
X-Gm-Message-State: AB4q+uHEUfQiusAfoa7RNRiNElInmh09FLPftl+8cIzsZaV2pDEqJEoj
	wksW9z25LJ3sRrpd3geIJyl6EZBFhk8MAJzWVAoLLUTTiEm5mooj/Ik42JOp
X-Gm-Gg: AZFdTZeGxJGo4DbiaqECHWmpsH+xfRnOxm66bE7tYdce8ViEhkWsS6HLoRLSxtb3jY5
	X//nPj801ZOMJj5GC1SUvuDCYugLrtQyKLnOv5oiolo5PRoAbgFTr550wgsVJf++2aoTCBpVBAr
	oCRLU04bnQFUU49UToIA5bqWEcmwd/OPV7Bva2g0LlAezHWqCxNztHOQyuGz5ucWDtAKs5NFdZ7
	Xg+NKDYkdkIP5WMkTkarD/U1IpdU2ZxrlimZ1VvJUUq4RQFDhg0wX1e2jAm62dvVHEO+jClBkJb
	oVmcSBRBgoXs0DE+9LiNrxvoJzDK+TnqDP9iR+Up+iCbGR/5KTTC5KeOy9Oo3PqLq6qBr1C6b/R
	YOYwqy1bW/+TnN8XF9sHSDA8QQglv0V414zcW9t2/B3I8AZat00erGXSjw7l1CKOM2KXIT+dFCw
	Iq/JP1/rje4hind+gVOtaZTIId95/1kL1BnQpVi9/wSl1FM+HmICAm0/VNuA28m4T6B4vn7Fdll
	cT6npouvHJoqDeofpcnXhqaOTD9dbMOEq8ycDbuvECLw0R3DLDz3Qkj41foEbGqQNl2LVmSaoI3
	KdR9KEOTpfS4hFzjfe6JKe2xMuAoQkjJfUtmBZOfpm7tnKS2TZF6/tJmGFywjk2YkW7Nf2S1N1K
	D7aGzrbFeGpE=
X-Received: by 2002:a05:6808:678b:b0:4b9:a88b:888e with SMTP id 5614622812f47-5899debdce2mr2346684b6e.36.1797958845929;
        Tue, 22 Dec 2026 09:00:45 -0800 (PST)
Received: from github.com ([172.202.174.110])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm7034432b6e.3.2026.12.22.09.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:00:45 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
References:
 <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
Subject: Re: [PATCH mptcp-net v8 00/16] mptcp: pm: userspace: properly deal
 with the ID0 case
Message-ID: <5f724198-3564-1d12-def6-dde9a5cdcfde@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 17:00:44 +0000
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

Hi Geliang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure regression:sched-baseline(6) =
regression:sched-clientlim regression:sched-cpu-preempt =
regression:sched-rmem validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (2 =
improvements, 77 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/51097233133

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/1168522d3d39
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1251401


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
