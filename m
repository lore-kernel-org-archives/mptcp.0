Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667924;
	b=IHKVyeYZHoRUta0EvM11KYiIyIWGSY0GNq17QHR/czHkIBW9qU1krFwEZotuxBDi2iki
	 9C6QdtdN68eLW/jZMZ2kfsdbL54RYg1lEMyNQUFPSv2PHjSJNhTuZTYIGT2P5bNvZ5vAn
	 TI5gBWjh8kZvUjA8C1OgJJ6SFWRSTxO043ClFOiPvACu+AcEWVRBsn4SQ+zfhmopNuke2
	 IX9ajnR3/IDqL5nJ0YGWy9ldp8phUWOZx4GlNZbu2AERbw6XgVOD6JgF0iPdbGTNPZm3E
	 9kGyHf2TfEJxr0BpQhNFMtdWvtHCWrI1UzBMZ0wgcx+Z6d/V4wTMvulRxzfIG/O9DNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=+/2P/iOh3QxIUMZaRI+Bd5jH7yqEvecZI0iUwlVY7nU=;
	b=ea0wCYdUJlD+4GbWDR/5euEA7BNgKxP8V1P8PNBrb6w5J4/pDJD26BHg/7fW+11ju1hs
	 SkPyuyQzJd39LBKTpUPNiX/d5IoB3gIfORxEKYWOFO/cfvEDzW8hGjniWcV0d2sCPfbKy
	 jeZX49jL1E0CiN1iptHVIcWAkMr8QZ4fy0Y7U3Yi8yyN6R/fDlrfiDXa7cw7CifDzPxpt
	 VawzwFnmEHHxmbPWwjv/hIBFyWzO3ee0qSiYYDd0mGWTaa3j75B3TEWAcXQ5hHmucKBMf
	 lDZplfLE3A+QxFmarjm289rF6OgPiFv+scYJcP+F6N00YWt1y5JsJkdvral65qLAUOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcSZy73b;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A28C606A688
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 18:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A28C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcSZy73b
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so731352b3a.2
        for <mptcp@lists.linux.dev>; Mon, 07 Dec 2026 10:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667923; x=1797272723; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/2P/iOh3QxIUMZaRI+Bd5jH7yqEvecZI0iUwlVY7nU=;
        b=xcSZy73bPYeT40Z2U2tt3Ee72JSRglLagv4/q7n66m2qQCovT88fm13+w+fZ4j6wzo
         Mqsx8Sb2Mn18gfZTfLK6we4NUZrvjjsXsRqVW9zNdROm3a4qWfn1NMRUzKCvYwWGE8ak
         9X4+DOItSdvbuwjkbr2Xuzd6o6sb1aMs3wx/oukDFU8XY6BGT5+AEzB44sgKJ1mhRuAZ
         l0/fQgdItEFgCIyuY8GGQTWs2dCG7xuhwSLE7HCem7AQ72ocCyZBOIICT0mWNrIgjiXG
         w9Ro50g4GgVhzG7kqyP0aMHCEo13oJjTb8giAMfTUJ5kWMqwUWerYRIjqHsML66JqNxp
         9nXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667923; x=1797272723;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/2P/iOh3QxIUMZaRI+Bd5jH7yqEvecZI0iUwlVY7nU=;
        b=zMRbAWrBqOn20gzqIwd+TZnpWgLvs92BcXphHpRfSUqDkXmTDTmgQKbqkovFPMiSsQ
         DJgbiAhunj0EPfpNhq2qjJbQlgC5iyIxAkqYKRRh4l7ZoyXSo781f6Sua9TsMihx2rm0
         m6eGWczR/DIAx1w8w69818slF65BB/Akh8G85YdjVf5se1m0JE9Y+DoG75UYNsoRvoAr
         qk34U7Z378+XUsjpjVxK2RUBjIgXNJeMzl9Xk7WvV5KJuQBeHk1w5jeRPuD3Ze/LVS5F
         OUTSSCQDmIfzDp12epp2yIruWomLUpvEQFp6fdY+ceiMnjPxXRAl4W1t6Ek9vTZSSBPY
         wv7A==
X-Gm-Message-State: AB4q+uGVTdyNyMKjlC1ngIiyFqowkArXfQTkL1KJ6QDtXP2GOicmbI4Y
	FDyjeDX991ak6gIcodkxQc4MC20G/+SK6BFnptgbXm1Gg7HiMCGjnMQ=
X-Gm-Gg: AZFdTZdRmZQCyue0Xw5RixQww3Yvq+OFyA2s7z65JXDRTliwUNthjDpgtvegNUSFfaw
	8QNB8bzpNUkBQxe5VfTWsaU/rfFJ7hMfrIGZvXoFM7/fxuntOqC5fxF0svx45nNhkXBiwKoj3Pf
	NeXYdCrHdci3CfawqtBWhGOe1KiXrytyo9xw9nfj2YN8vhZA256t5VJjigm4UeB73OVwzGe7+LN
	mgUkxBMhXm5YDixvlIqsE5jfDGqIXmnIFEbZyNqHf9b+PxsXQIghBccB6AsOggMjnJ6djRKig0N
	dN55VjHnqjNZzgxpXRnVuXDa+3JwWpDSz7vvAO2ECsZgND1EiXuDiXczEjkXAWL1LyTIQqVveRb
	q4IVGh+Wwp1IqVxpHgPtYGJYG+e9VRyyYla6aCW2jvlPQE9JgbjLMWg8RCTMuvF9sBbSXtekWcg
	TZkXn2lcFfOeZCt61fI8OsqCD6pe+ESqxsGageI5046XzNYqfiCqFW7exhirBET+dCmcsTcTUS9
	DfxF6naWx5nHuKV89ZsO4jkFfoGPel8inFicVZ+CoqlPiJwtOSyHfC/7cOaG1WQx/GEDbzTEE7g
	jU5WjRpVtNISYs2jFKEvdv8BeDf0P0TlGD7z/rs=
X-Received: by 2002:a17:90b:4a04:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b5e06f12b6mr11352098a91.62.1796667923260;
        Mon, 07 Dec 2026 10:25:23 -0800 (PST)
Received: from github.com ([20.171.3.225])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm378268a91.15.2026.12.07.10.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:25:22 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261207171102.3101477-1-bestswngs@gmail.com>
References: <20261207171102.3101477-1-bestswngs@gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of
 sock_copy()
Message-ID: <0ec4b088-62ba-41ca-3b7a-0305ece1af48@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:25:22 +0000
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

Hi Weiming,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline regression:sched-bbr(13) =
regression:sched-clientlim regression:sched-cpu-preempt =
regression:sched-loss(9) regression:sched-mem-pressure =
regression:sched-rmem(8) regression:sched-rr(3) regression:sched-serverlim =
validation:sched-loss(2) validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F=
  (3 improvements, 62 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/47878546112

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/2002e2f5b15c
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1234720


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
