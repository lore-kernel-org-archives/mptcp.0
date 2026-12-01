Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108910;
	b=z1dXGXuAisZJ0zQcNhsS6WwJGJauKlxymNftXfB+oCyNmvsEqdSYHMZJx6ePV9aYBCAF
	 44uQSeRJ8wvY6wyRoZJtN/T32FtDBOileFxW4BSoOfN/HkzwZ2uoWghLKHq2r3PiJ+ffG
	 cu5PsDmzodCHnOkvbrNMttU+hFCEALZW5Govh/bRI8X6He7KYPn3gyOdPjL5Q2QGW6Wi6
	 DGYChZfzmQ6RZZhaivTYwbOTE0ign3o+q8sEEBfi3ARa1UUTMjRzkOJgyPAkvIlKk+Zlc
	 +sX0J5luD/TK9a9Hkfy8SCy637bRmIY4e3oK8fuFBsK8D0mZ0nCZpkNUeXV4/s9eoTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=r9wykiKzxLgGtaaZPSf7smE7I3lR8T1FkeHjcPGYEDk=;
	b=onnhMEWP/+Ybl9KBezB7ZOo37CQ8anukw1koJnFfqxDJuUOT5JF9QY7xY+B8JXTUME82
	 tdqlpH31HxHO//UguKmHoWZUTc5U0MD5SRSShBIK+maHbpce6JTlFtk24GwMo3U7h4bHI
	 HvihFVz+xdxC1VK5yqBU2iJrS9Z1Un4ZdCeWdNdk2EXzLIDj2JmizfJeRDVQdNgnGVPUp
	 /Tk/eO0MrOfASzH6oRUTeUVTi9uniJ4UoJnVOjv6W3jQLdnzzUALO7kQJh78I/qqai1a3
	 NxbIHGo2Bohc2r6Mg/F5WJEgAxDJhl7VfXsecUnpf+gl6YXWUQsPsz2uVbHVDNwPqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izp0jQdy;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A984960A2620
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 07:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A984960A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izp0jQdy
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0458cc9easo88521455ad.3
        for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 23:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108909; x=1796713709; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r9wykiKzxLgGtaaZPSf7smE7I3lR8T1FkeHjcPGYEDk=;
        b=izp0jQdyL8Lum3trR52kcmFk47DHHONlK3d2e98bAWk/Ye3zpcpZxezSdLZzo1sdPF
         rWpoj0ucpXkqaI8cHYpojQ1a6yQIrYs0yGiFBFGoCx6MUfdID9wbIDsRCAY5bSrtyTNT
         +1pHtkXQl/e97SCZ7mUYBeFh7HyT027CIg1MPJAZ01szOCmOBTMEvNabdLZk+F2w/zVu
         NsqxHVKt6AjgEnhYw/WEFrF8+rrop+zO9YkuTpbWtLZWW275I0+3NSw1VLftMD1K5lmx
         YXeUfOgI3AeMz1OXiTjv0lGI7wnETvOny5jNoMuBW7ScljF+zG9fAkCIAjfksNLXXGsr
         aS7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108909; x=1796713709;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9wykiKzxLgGtaaZPSf7smE7I3lR8T1FkeHjcPGYEDk=;
        b=R7Zt1ERsBapPaB1sed/zgrmEKABH8o3jhQE1qYleX020csBuTrtcqRHMwUWIOOn3BQ
         ltJyfQUERVUDMbigL5VndD/Q/gNp4XH7pfnsCXJs5OX8k8giqSqt13W/NEdoDGN8+zTr
         sR29EvTjekSI8vvf0FExsS9Mg/xr6G4okAGXI+NwFE1rtOP17RnHyyRZ7GzbhRWNKJLH
         w7zre2yGbY85lZxvtYHnf0Dub0V5DrfLq5Kdf+ZNsKEt8zxIAkMRrGKRMdmCloyO0rtH
         Sb39j1mm2Z0qf3uL+Z6CC4LoILYO3i/fMbi5nghxKoV0Fy82hG+uNm2VHGYqb1G+lRFK
         fvUQ==
X-Gm-Message-State: APuU4Z9455MiayYabOX3aGFaup3857WyBK0sExHtmlo1RR1F/sa4R5Vu
	JPGGaEhRn6cA+EEUnqVbHUAhoBio82/yTazoNZheJXpPxzGCthUSx1474dbB
X-Gm-Gg: AZFdTZdEFZRB81X4lcDMxD2smzPdzMqrYJfRpBpdh2YnqSiFvGHSag4c/AgKRJKRDYd
	cSD6bAEeybFZTJanuanaiWvtZzU4zjwpn0NDre6L4ixtSuhzRNVXXxhGN9f/8GRHsBdqckoRI7Z
	EbbkZWcfh5xTAM33gpReH9EsPm4okUj2i3UnJVNgDvOmtLoZ1I3g8taC7uDmEs4Qe75FbqxvNzF
	NQcMkW7ODBWCHgU4ZJRnLlw/miKsNaiSXQQRPKTPAEnQzFeg3eWEKNAxrFWBBTfBSso0v6ah0wc
	chepznVEt1L+/MHy/cn8Yr4iHYp6zQwuZIyljkfUbFx0hCzF/KxKQl5Qym1ztvkHXzaJreq/csX
	SMUiStzNogvE8cHNHzWiaUuzDMzKnLhEgPhrC9HeTvPnHP011KUhazItDNRIxNfCpsYUi+jkS3m
	egTnZ22ZOqM8y1E9LA9f1gI5unFyun9/q7hkI6fz9qaChyOsega9Yko4yStVswcpE3d1f+k3vag
	TjYxz+mYfsqH7021X32HNl7K+kHT2NakDfEw51lbdT7gqIp0iCBcrWbJY1KW8MGbBMfFOI4uUL+
	f2F907+gPHRQl4hsJbpvxSBY/hKwrj3qpAMgJTfomocGH8ZQQGSTkZx5UaPiY1hOnbyPE+gVOAU
	JbD8NtrIj9/FiT1JNxt4=
X-Received: by 2002:a17:903:3890:b0:2f0:60c4:9d12 with SMTP id d9443c01a7336-2f060c4a5d7mr360199145ad.17.1796108908797;
        Mon, 30 Nov 2026 23:08:28 -0800 (PST)
Received: from github.com (ec2-3-42-157-129.us-west-2.compute.amazonaws.com. [3.42.157.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f147a9esm176400625ad.72.2026.11.30.23.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:08:28 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796101973.git.tanggeliang@kylinos.cn>
References: <cover.1796101973.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-net v6 0/5] mptcp: fixes for SIOCINQ
Message-ID: <1bed0e8e-a48d-74e4-8328-592731621007@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:08:27 +0000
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
- Perf: Unstable: 1 failed test(s): regression:sched-serverlim =
=E2=9A=A0=EF=B8=8F  (1 improvements, 14 new outliers to review) | Success! =
=E2=9C=85 (15 new outliers to review) | Success! =E2=9C=85 (16 new outliers=
 to review) | Success! =E2=9C=85 (20 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/465854=
61161

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/cfe81e4d5d18
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1227632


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
