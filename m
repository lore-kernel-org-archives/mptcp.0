Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854972;
	b=u6WE47POwbJ0i3h/x6awYmUNTbK2NzeaemAb2JTUxBy/VSG9l1UdDgE4jrruVLWhIzH0
	 ebt2JFYs/I2Kr1rQi2f8gT/GP5t9NTUYyf/dXtoFwCRvj8tPY0mV4mH3xBZ2TS0KLMieS
	 dz7X9yNHhaG/WOWey+VR1YzywdiWpeju3dRmYOhjtuuaovrCRNpUNfxv21fVcKDTXuUmp
	 h1m9sZ85k6swGVPGQ24cbqQ9Nzy94osN5DqD8g+0NKzwf1wkpeGRZFnoeI9daKPkzACH2
	 c3LTCufLnApkVMkiCuWux1GmcmSuJ0qLwbDkPrx3pD6J11toulMnmTYcCz9thXrHIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=v5y+dnUWxWkKBm5Q99v8JsfkmacB97ifa8aHzDoviXU=;
	b=w8bGzS53bdDFHQbcAWeANwHAxubPNYfoO+WFLS3b+LMhsIT0s0Tx7JnIt7+CD0GadKM6
	 nT8in/1kRA7Uimj73QXc5wKl2wvc1LnDyGmZw6v+38aXB/NDJKPXtMCyCpMGMXLxI1xaE
	 MEqmNYpAibwulCj2t2OWsXTYJLHV0V0GMOBMqws+zrp8wsrqxQnKzvgjHocVqAxPxv9yJ
	 Ftgbv7unPscc9r5ABFq9NgrBADz8qcM9Z2pqAbjc8mTQbOXXF/fHxyVgQ0q033lG2Dp86
	 C9BGjcrEVzVZA7XzSh2NEStqU0YGPm3TTDZ23o5fdmXSru7rHRhXsOoIsIl3KrlCmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEOWCFR0;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18776606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 12:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18776606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEOWCFR0
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71e0105c82aso2135800eaf.0
        for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 04:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854971; x=1798459771; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5y+dnUWxWkKBm5Q99v8JsfkmacB97ifa8aHzDoviXU=;
        b=nEOWCFR0sdvaOM4tlXOalXD3rzL70BMZZi0q4ipWESDHbaR8sH80GWNGAKVF8/k2+v
         DjESu7jmTacpUj/ejduUvYiq1xSB2R6qEJzwIgVHLCpVd4vu+dhqCKsgO0/ld9aogmq5
         CaaVUl/SbxezhIHWnm66V7K4p+gMwE1am9VNYtY/F9y7wAKMACdcUy+LWcc7k0r3KYde
         UJKD7a+nkxBETAvBLDNqJJGV+vJmgNvaRPpfG3z2FBZ7zA0QX+qs8SOTpPQRnbatE6s/
         AYzQdb4p+CaamoVUKEJtNL5skL87ffanNQHYK1dA4nQtMXpdiRwNEHDfDJQonI9HY9KI
         lWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854971; x=1798459771;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5y+dnUWxWkKBm5Q99v8JsfkmacB97ifa8aHzDoviXU=;
        b=l/0KsmL6lyZwVYLFLLIApT+/nJE+1vg9onCLfNh7qOEMYS4ZMtGfdaf3UD1uXQwLvr
         n6PXOo7Nf/OpBcBTzo8QJPJXyays4AVPxXW1omba3GqOiPrtcZPaTVZ0o9s0eZubgsuN
         wbwKmw3EYypX3a8sBENPBHKNrMCkfuGFOvtuaWUMcsD4peNoaEST+NMc2SHAhMPqrLwH
         zr9vh14r29hGWaWPt+/ebsr388HwGiFyGsfBDJQlYON0GuxgVxv3vtn1FVZZTiHQNip0
         3fz9d83JNIcTtYz8+t7rrcCnL8oFf+6O/HUY0vybbh/5bhF4Jpv8FimO60CdkgDQj6BI
         qXkA==
X-Gm-Message-State: AB4q+uEpjYaUevDw8N5eydTlonBGN0fkR30GQOUzNkG1CHrG9O3vbhEm
	zzTcuHq/76hNVAfvUesMFnXg10W8UiXZgPkdrCRj6oxwJqRYb7vG3tyF4uwM
X-Gm-Gg: AZFdTZfCLBmUBcZzcL43tHKhQBi0pbymQJrDh9cUP5ySkMq8Bf5qmNbJJtlLMTUAuB3
	jqkWRQnAPEAnLSwoEwKk6l3Ii8jLMISaBCywEoZMFXF50OPOrHmgGrktheO18tu1WVIwYgQ9lst
	PCvNzB/5y1oBXu5hnpSJaKrvcP5UcP5m0R02u5PXv4NzHHsgTvsGmCFPQbcyO90PqTpChv4SxXf
	rjblkjsLkYur4xp2Ra39QoBagg48MtiKnF43dA1Ynx8qgicjHmoR0ERwzjEd0Cl6svQKhOPno2l
	4Zw/ALl/41yx8eIwWvbBBDaIK3B6PgcMpozyyvnuhz4na9FbAiDIoAHtoLbweF7tfLa/st2W8bS
	7cKK/zr0l1G1xeofMPI5oKL6QLHkJyDYRs2dNYxYi+ADsxTicu9vl+AV5d3bYWGa0cLmXa+7rQy
	bpLIv3qBEw7Bk8ilfFuJ7nADL0HoXnVB3aPxQ6EuH24Zh1Am26bffzwHYUk+iUJugwxMXKFkTCq
	OFo3Lteo3iLV+F2OJLau09OKBw3FSudHnNF3DhUcIRp/tAK/1jzqoayGSbT7FxKZV3OOyzaZCkR
	1zCsSpaEvF7Cxx/9odPZ8h4JG39f0xNCCj/KRB5wF7lih3qnM42GMyw9y/25924=
X-Received: by 2002:a05:6820:2911:b0:721:dc1:db4f with SMTP id 006d021491bc7-72ecd8aed9cmr4392503eaf.82.1797854970962;
        Mon, 21 Dec 2026 04:09:30 -0800 (PST)
Received: from github.com ([52.183.222.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm5470384eaf.12.2026.12.21.04.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:09:30 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
References:
 <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
Subject: Re: [PATCH mptcp-net v7 00/15] mptcp: pm: userspace: properly deal
 with the ID0 case
Message-ID: <4e21f502-4add-b54c-d02e-d601d054cf0e@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 21 Dec 2026 12:09:29 +0000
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
- Perf: Unstable: regression:sched-bbr(3) regression:sched-rmem =
regression:sched-serverlim(4) regression:sched-weak-secondary(3) =
validation:sched-loss validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F  =
(6 improvements, 137 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/50789406538

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/045cfd703a05
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1250192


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
