Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366337;
	b=3/F9iUyd6SYF1DwR4LXpGHQnshic8NQDx4bPWmT50aflenQgzrSBKJ7uEiPJ67KaVsQf
	 BunYGMGMFYyfo/kyNDKGnCYoJCwt/2GTU/Qf1kvOIj5BnhetEHgx0wL2wmHu4lvwup8DE
	 d1gF9xrF5eMgdaPIYf+ceJ495Ch3rjkXT0Yrr4xynZ/A7UjI6pk8rRuNRCwsz4sc7z4kB
	 OrDFIwFjG3+y0yT99vNkp6NCLt4teuv36PB5Vww0sc8CJAwbisYx3W7ochr9VGKf90JSW
	 NCcvQMFlP2JvSVtW3/cT5ko77niqxqvRmBLBgvQQlpvcB2fSUvObo1PD62ciQqT15ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=N3hZOOFde3IkVpen62NqZD03jQFTFBnmU1noPdE4Ylg=;
	b=zYmO0m8mG5d5gJ23hDH7vNf0Hv982u1dke0vT4NBzCjbrRk+XOagTC/yrl03H6MOZAdE
	 otFQzZhOBHtvAzL1De7/jRmg0249++QXjtw7qA/3UmuVTW1hhZWKYOpC1JHIpWS1JD4/E
	 6g31kKicsNY1hdQv48mmLhu0zTjtP5Tw7qu2t64glHYw3Nk9B5FUfxFP8wFPkjo0btg6e
	 17PQgU6FvB+J/PTkJVlmbFxDD+XC0/cxEa8vK0UpyJn6tHR0RKqYaGChuIsuv2IwWz3/G
	 6l1ccUL87yQKNAWwsFzZOqWIVRjKA+KHWtmqom5MIzkDg2UCGyClVA5ez3Lbs3OR4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nGUqgex6;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DC606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 06:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nGUqgex6
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921365696d9so4811916d6.1
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 22:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366336; x=1796971136; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N3hZOOFde3IkVpen62NqZD03jQFTFBnmU1noPdE4Ylg=;
        b=nGUqgex6sRFA8BBKgRGCApINYdsyieZU6vdCeNLr8sQbVSy9mQDIT61gkUAhsyMcix
         4kUJpAEr8JFa/uyBEQ3Zh6nA93DUoYxJDpfD1iiFm0cQEcxEhP1MnGUEAV1KyOPsMa1O
         4Z1vXkFVF3TrVf4yl2L1IvMJNdAOKPMblddwfTRtvcdMgYgXKa9JYbhybdDWDqPM+Dur
         glr4amE4QIosmFtnDi0o0i3Z6T722L9yjcb4AoSnxEvBZ1aUf2ZYbYfQnGRKrrZEnuB5
         3S8P6bS+zfJ0JePTwX86mIKutM2teZeshbZo5w8hUS8sReyhNsrSQ3fuwDhCrI/fSdQC
         XbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366336; x=1796971136;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3hZOOFde3IkVpen62NqZD03jQFTFBnmU1noPdE4Ylg=;
        b=UGWG00iA2pblTuJxUBc4IHH3Xpby3OwYJCSxj/04uwBlT/qq1YA3OkfOEE35xx52on
         wzMdYhnrjtmiHeQ+3FB4BmlmT5qHmcJU8uGNPpvBWjPaa+OpyVb1m2iZM45x0VDsU1MW
         96zD9lnM/AMKpDcbTTKSZl3wQqknIhRDi7z5JNeyWqavY0f9/AEsmd03E9r2I6N3UgJK
         t84xUCPx7RSEQqdtbWm2JHRBcXLnyUUdx6F4arqC5C5+Rsqtj8bX3mKukkd7tiNBi+m7
         AgQVfUkIhyEMjxIui3YDVsjdpPcz01wY9FgLPZBK+eHMqdaEJ2ao6vwtFe9UEMEG9bfT
         4h4w==
X-Gm-Message-State: APuU4Z+rR00fBeEqqponP7bvVdbZ4rLOcru6QIoAYYHIOgKDbUXyrdS3
	RKTcJ8GlWfo3AJNkDVIMnDIhEjaqx1MyfycBFoHyZQ8xHHsavxCY0h4=
X-Gm-Gg: AZFdTZcFWcc7wAICJfKZVHb67ZutMv9wf0D3T0P8qWho1iYSmMUjUOe0A1S7bas+5rm
	1vKfnxb8Z1G5hoKnsqWWLufkQ7VPQdnpIwGj11NoBRrPkAJ50MEmHVPoWxc1E/RgDvr3vPaVlcN
	Yz4nbFMHMqLaBQCCbMb4dyKK7tm3lIrnx5hLfK6jvwK22R3zsf035LalvwVvP92VrQRxi1LZBUZ
	VkSfMs7JStwGhb9qafl6W+nBaBOt8vi/yJWD8bFSS8o/f2i+z8sU4St77SeOi7ROnfSdjNzq9qL
	vwRmUq1ODmT0lX4x6qvc8DOIgChrWOh/l7qQY1ei4DkQbxlDPosmgSFQbOpH87v56yRg774kNnb
	iqnHfQmac1YSgCjIEFcqEbX692asKNIDUcQoCwMfgIdhCnxkL7NgY6qdc38+NpXuZMs3gMzuYtP
	20HthmCy1T6phyZ6OBjzEwKqn2qUb+Gcz4VUOEsHeAVOHuDoa580aDXrZP2KkIDiNFFx5cYktlM
	MqLJQKbG4WsmgMvidf3KdFgTjBPJur2NrjAKymn9DaEWkNm/FGpWwPiR0Y+MED3iRYFqk1rnu6K
	k2L0u/kbwcKwCRoKD3dIYczTNWtPdb570tovBfco0Swo
X-Received: by 2002:a05:6214:5190:b0:921:ddf8:c2dc with SMTP id 6a1803df08f44-921e2686897mr16304046d6.51.1796366335419;
        Thu, 03 Dec 2026 22:38:55 -0800 (PST)
Received: from github.com ([172.214.109.193])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04150b5sm16383006d6.0.2026.12.03.22.38.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:54 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <179633974213.577499.3953204420789445318@skku.edu>
References: <179633974213.577499.3953204420789445318@skku.edu>
Subject: Re: [PATCH net] mptcp: pm: preserve the port when removing ID 0
Message-ID: <dc524705-e485-0f27-138b-b170591c974b@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:38:54 +0000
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

Hi Kyuwon,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-serverlim(2) validation:sched-loss =
=E2=9A=A0=EF=B8=8F  (1 improvements, 69 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/472760=
39899

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/22ce2f2f24fa
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1231487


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
