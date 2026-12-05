Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460559;
	b=UtQrV0vUTP1kdU2zTZI6NLB51FvuKgEq9nZqQtZQbB3DbFeLVbax8t+TS3ABMLX11WLY
	 yhZxmhPkaoBa1YK0UNP5IiOnpeEvg2GhUD4Q7c1H2HIsvAsnZX/mBHsF/e5BTXHqds/QA
	 2PXb08l/GGqoBTa3kLTM7NGwqoSGDtjxpnNByqhI5mYP/CFs7eeWX0IAtcrvVDg0voEqv
	 V3md8yybu8AJ1FVVn1YING42w6Vx71vcN5lM57vZqjfO84v/k8bKMc97Ckdne9snSQE8Z
	 0v1uk65eL8T2ka84YZVfeOSw8lWO9e9a1F8sM6o/8CgHr2jo6AIvM9jCjCUkOWsLQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=u8tX8LEN+WLyjiSWzBbB2FzRHwbhNL+u2N1490bNRvc=;
	b=ON4G3ztoxwBpMwqH1EaQBCOVwD4+AC5ZMARuYavADIVX4kCSlSM0Y9BPGm5hUnq/y7sE
	 jxROSClJBK1KW/XFv8T5NyJM/g3IAEropaIuhd+BGrY/SY9XK6uF1F2BsNY+iB8G1jHFB
	 PINfkuM89ZI4hzrMgCnr+Z3s9fxWdIRYSq/AD104s8o01le7z1z30Naqt8KY5xHnPFGQi
	 WZtjL0kG7LNjTWhNb2h9k++S7oREG/MaWBlOUiveeB9ButSlLtoqwxc+nBuq5+UXDUJSE
	 aEkoeDI1ucn+mbPfiGuLipxyqugm9BY5Mhstud3ipGZPWBndrrrkghJiuOlv3sMBu8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhfnmSkk;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7E8606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 08:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhfnmSkk
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so13472385ad.1
        for <mptcp@lists.linux.dev>; Sat, 05 Dec 2026 00:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460559; x=1797065359; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u8tX8LEN+WLyjiSWzBbB2FzRHwbhNL+u2N1490bNRvc=;
        b=XhfnmSkkdK3mtolwziD+LsoByqjYALuLsLhE4CoLR3VE3oxLruVRLOpl4Acu6peX4s
         V6nq2JFAvm6HS2s5GWVyTdXmNovmZqaDSB84AaAhozh1TXn9To7aL9aMR7guZ/aGEiKk
         BzRIa267LFwYfdRGP+r8LfQ0CrXRuQUjPkr1YqFLJKzzUZjf0z9CwX+W6I4lMvseZvoZ
         nb6nOSsSBD/wvTskRNRfQSFY1ut4GlyP+UrMe2OkIZSK8MPCwJtiLJzZGwifMF3JHCQJ
         5wzEibPorUfAe3lBTrJ9NA4glhyDLPiWWcw+yKf0IHa3kMOoES3jamETWQIfNIR/MTFq
         qOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460559; x=1797065359;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8tX8LEN+WLyjiSWzBbB2FzRHwbhNL+u2N1490bNRvc=;
        b=p3PA8o9lAmzEu8nuTPQHvLGoAaMhd54vNusz6l0BnYRmR7JWJFIaFJS6nuH+mF4bkm
         1ymEzSBLlZLixq89QG/VPSmU9zC7eMk/f/Z7F9kjS+lriLcVAO5yKtQVCWDdHnst080W
         T8fi88vQvPXvoDNQ7mdrQMzdzslzf8SYG0xU+QPJy4DvQF+xygUwSv0To2QZXSwWncUJ
         SKC8foGRl+pAi4ThqJ5c7kphkmvTcmosVud4SgXj+gimSqiDZ8NFWtZEhPRbPewH0NAj
         +OYddVt//5bXUryI1VR+jOPIeILEKHWiEA/KC6lUYtLwxAh7R2MxxRYDnSiBX8DruuIU
         xTXQ==
X-Gm-Message-State: AB4q+uF6jcznXsRDIAGxTxGagakSqXO358RF8holC0tDEhBrOb9XOWlD
	HFKQnTookT4cT3K0MBlrRpZfSuqKhSHnXkQCIxSHqBVODrpp9WDH5jvT1Io6
X-Gm-Gg: AZFdTZf3yzqYVMW2AR9IU/njjuCi9tSMR/8kvl0JflElmKcY+w7yqhdfztyR5fysR7U
	Zug33etZ1xkeS7kHN+3IdhZuF7oXf3sckAKkJyp0OftAl7jU3Hn2aKmuL+jptv7rAz/ZNVSTp2X
	S9Vzlty5hN4BryK4ers44SVKXFeZsvV64wJH4+G0w0WLlDd1eMU75k83vxRhxaQq7RMCru2fGuT
	P80/0gfFiwnClk+y+9hlfYSl/tTKSFzzCkXdVrzMZskkylSeYL3qBqs2ogssy2DL7UjOpVJF1W3
	1s+j3jDlGIWaXKwADRnGTVqVA9peN+8jNxgxzYHSN6kxQ7lQeAcuL+Qe67iw7dTmBi1BjOCihKj
	EeXV/Eni1/kP804jqNphN+B5hV9MYbe3nIzFc5aeN6QHqQRrfSNunzNHAItKEDxj6jb8FBYJ3M0
	pJwrLMrmyzD34pfVch6Dha9YHC5LmWHh/aELfcm8kiS1Y/OvWv26tkdu8KMmqm4pbOSNmg2/6Fu
	b43gTKk1tvYYatqAcLYfLLbmKQmA0kJS6JAsU7QZJFNSHdmIa/bZ0GFJ7Rs0K6YLiMaJw+O9V2Y
	yInHk61jgKaYRcAThBmY8Olxe4pQ5gv/o09sCuip0S0HVZivnZG+yoJdwdItAVxkOELq7SuGyLN
	XY0F/7w94kPOVF7mlJos=
X-Received: by 2002:a17:903:2288:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f1ba133abemr43719295ad.20.1796460558580;
        Sat, 05 Dec 2026 00:49:18 -0800 (PST)
Received: from github.com (ec2-3-42-157-132.us-west-2.compute.amazonaws.com. [3.42.157.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm25071925ad.30.2026.12.05.00.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:49:18 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Gang Yan <yangang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796455402.git.tanggeliang@kylinos.cn>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v12 0/4] prepare interfaces for kTLS and
 sockmap support
Message-ID: <8af4e0a7-890d-32b5-9499-e31c3a3e832d@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 08:49:17 +0000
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

Hi Gang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bidir(2) regression:sched-loss(4) =
regression:sched-mem-pressure(2) regression:sched-weak-secondary(2) =
validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F  (2 improvements, 232 =
new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-=
next/actions/runs/47496537274

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/bade375276=
e2
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1232723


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
