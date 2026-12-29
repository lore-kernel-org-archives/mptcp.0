Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550809;
	b=KiV5OSiK3xRtn48LBVAdyzQj+gCQZVET+svMR0jfGzsKWvn5xY7BXzpv54bHCcXD8Dix
	 mKy7ZdPy96AyexPRUyFL3aEv+9RiAePECgbc3K1mkS0sUjqPOx+idbIic0pEbbYNvGNt0
	 0ompFwRv5smp40L5jsdI+r5GxeHkdu3MKM0tHzCbSmpjjuIpfQl2FA0gr7nh3vvPe7wfg
	 HOaipvBiC2IGF4EpS+UVdSuSSAYblqclFEgXCegWdYQcn99MI6jO3jsjetYBi1Tx41hVB
	 gHiaRTuHEzfXxgad0q2RFiWxcvgYBguirpef22Bxh8UPECSnQAcWqWKEBLAp1p+kJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=xhknBYPxUQl6OOGV6t5zGyjlgbGdzsLAQREtbXcbS0o=;
	b=JBgW3A44WgpH3VQqgZ9XyIJ4no99xI7D++Lganp+ARmRH2wWsr+F1kzrJIw2obrQwXT6
	 gJG2swaA6ZRcoi3bsoDeGoqMlfmQkL31X9yGHjcYpP/3ntJXIQV4QRl2hstC5gZIq9Fwd
	 mwyJ1cmbWy+fFJnbGOponYXst65pOADDpp3IjnlvwHbMGpbkUc/1kIe7Cv/uZY3QsBYHW
	 yvXj2L1hblF6mVWtmc992VGi7fuBynrNDhTNq7KHVQyInbdApaNDK1UUqZw9dLdhCvOQ4
	 OuuxEy4Gcbk9UtovMhO2PY0mr2rtVdjJkSh0uvAxlVJljC5ERf1KNUl21CV7FMxwu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjmfwiYv;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D11606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 13:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjmfwiYv
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86652a70a63so4139432a34.1
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 05:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550808; x=1799155608; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xhknBYPxUQl6OOGV6t5zGyjlgbGdzsLAQREtbXcbS0o=;
        b=MjmfwiYv9NSYDyJZ5pgg2hxyVy0zC8LSMCrdU2IKaU1oJUGUHyhppFkd83CnuygWc9
         ehmNIqZtL+b393Dtr5NjDCODB9Db+TLN1mr658+/RRQ2SHHQ7pVNrUni/qcARzb87rn7
         36GoU3ZOBlNF6prgvrlXeaqjn2XDlKXGRbxwI6NTcJTN0/u3q4phoWLuPHJ/Irfd91kO
         1sVSyH4hOh3v2pfIoGzHF7owUMfsDk3CImDBm/1K5OCnsWjmhfknUhQT7/72WzGoMcrC
         bHMhVL+LTQb7PliSCMQUvntH2L4GBFQQ5cWmTIuUs6kvTR5jpFFZGElrRQYexjzd+Vu0
         u8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550808; x=1799155608;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhknBYPxUQl6OOGV6t5zGyjlgbGdzsLAQREtbXcbS0o=;
        b=mEgi8vI8OpQ5eWBDMVJIbAI/8dqNMrAv2VJrzjHLo3HvGUtasiXIXf9SEHcKWA6p1W
         rxkjDI8eHgH5rYQbn2erwQCxXyacb39ry9L82dWPsAjdvAamDRH9ISuU8J7Lm6jqZZH7
         4Oexgm/67hJ3ItDU9CurckWrgYtr7HJuf0L0WJJSYYQMKvRaegBCF9U7nbIR4rmXGYQN
         qABI5PoynHQlCJ7JA1b65YeaizRdpabmjg9pqvd0d7MfX5dtBv0B1cJpC/ZRotYRAt2G
         ui5IfOxq9HCAg/vrW5Y+tmWc2EF7hcwbIl5NVFsKYtXuDvgqtwEcKdFgfj01rzv7GjTu
         +UEg==
X-Gm-Message-State: AB4q+uF3YsCboeAv+aq5+Vzsv6uaTeNCHQ3epJwGh9j1h515JdGOuc8F
	DE1neod/tGisH5RFpAEVCGz3D2TiBG7VJ0nbEj3CJHGa9fG/aY7u5ZCr4ajO
X-Gm-Gg: AZFdTZeUYBy32r7Gfytawt0veKfvtAGoD0nbqx9bGP0lPNDNwaUSzzParLrOBOMsf81
	x+nEp+JFwVcQLZxvs/tcrZOaWs+qIZSXEsYjB/juhckLOn4MG1sUjSoag/UW+vhV5spuQr8h3+8
	uoRZgqQKGQO1jr5CSIwZc0PG7ue/XDXT1ymqEZ4f7QGT29uf7PRHeAeT7C2sf2n5soxAObEMa/z
	sZWPpbEStadEPlzKBB0Vlqp00Kxj1em8Y1OX4DPPq7RzxwZO4L0ttCGX+nMJxmIKvxpUNweR2Gr
	8Dyv08CsYLVGcBJluzzShO9X2JmkButV9cu2EHmWBva6/xF5rXXmDBQSzMBJE6qJQLqxwCGBC0Q
	QjhRhlIuS63N05OMrktq4if8TpR4qy/xw+4gxBfTQFuP0PieFXv3T21yoBuGyS7ltBco4iPbtyd
	7GoIqvyqbgOxpETgC+wRI5NZOXWwY70cDnJ1gM4uKBMRznE0HknIKtLTpikkaVxv6hOBvallmcT
	HWBCurj/l4/IEYJRemEUPwL11tF6zWeXi2ByelP/K49vFwOUUI5eKfqQnbHXmEaKdDezFqvmRFH
	/GmAkoNhwzClbWF5C2ax/M6hh1JBavYSzP2ghSfTaZh5kSvKlPaohDeppEQWkw==
X-Received: by 2002:a05:6808:150e:b0:587:604f:7978 with SMTP id 5614622812f47-589a0594cc4mr20214041b6e.8.1798550808428;
        Tue, 29 Dec 2026 05:26:48 -0800 (PST)
Received: from github.com ([20.59.251.78])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm21475320b6e.5.2026.12.29.05.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:26:47 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
Subject: Re: [PATCH mptcp-net mptcp-next v8 0/9] mptcp: reset fully_estab
 after fallback & reject MPJ earlier
Message-ID: <595adb40-a23e-a0a2-6d53-4c078a06cc2b@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 13:26:46 +0000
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
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bbr regression:sched-cpu-preempt =
regression:sched-loss(3) regression:sched-rmem regression:sched-rr(3) =
regression:sched-serverlim(3) regression:sched-weak-secondary(4) =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (5 improvements, 114 new outliers=
 to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions=
/runs/52521084682

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/33994029fcde
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1256113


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
