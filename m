Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540955;
	b=NMGdB80CCRQyhfLXLzSI7zgWjGB1Vsf79VmQtgOmsVfQnpNarbxRIeSaFjO5JfK2ihqs
	 ZogXpa/J9DiL3HnGMZ9c25VJdla910GaS4Qx2lT/B7fdncdPRQynWI8lBNKB/W/1hNRrj
	 fltgnPhtBcIh1C1sCBReuBFo8Yn5u/ArnHhpon360zFcbSwS72PPznh76xBhRE2Xv6s6n
	 Zjjqmeko436edM1VoM0O84memXGDAQdG9Cu0rQ6bLnR8h12FW91oyYL0LHJ4E4fbBq1WU
	 u9iX61bnQBcqCZgF934G4gEgc3Y0ccfuSZMVaRHPMKdlHn+DaxlygmbOeldpRZlWTMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=cOftgZBQZ6vUZ2mHyObCUPxBTfxr3UBo0S5tnw/ki5E=;
	b=ZCulL49sBnx7jra14px4WdPvUMyEr0f/VAhXFfCXCGm2LTk6bKqz2w9OCJt+8xpB/DbU
	 4+3A4/JHyS3qDE37WhsNkb6iKxcJJNw7hygxJ1nB+vsxFjY87T/k+B6mt5lQM3cCTC71n
	 0084XuC7rjIXq/EG3xWcBgcQeAAMYxq6spAP4taPme8+ZfJxbnXleaBYvOfOQxAF5M6xT
	 xLY8O1AH9KYBUVNzXMUgp7WqscTCktqF3oyn3UKv5AgOxoIpeY3f8YpyIJCHwh5KEeepc
	 0Ok8f/CeRTcmo0Z1gQB3KLU+iQWWrQoNtRMRxdLt0aoA6ruypvcDgjNeAzmiErDysEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vsmt3NBx;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8D2606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 10:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vsmt3NBx
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8665b74fb4fso3720749a34.3
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 02:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540954; x=1799145754; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cOftgZBQZ6vUZ2mHyObCUPxBTfxr3UBo0S5tnw/ki5E=;
        b=Vsmt3NBxwIWo4NrctFWpbw5bWzpqP0r6mfY8em4RTuZCNqwXWDRJZ93lgEbekY8xzn
         TJ0zlj42aDdDGaSHkORkkOHbCACwxy07b4cvLf7A3v2i85wqG89RWIzc7yJ6SxfCC/wF
         8XJV9DwNNL+/fYuyXPw80JFngvcjMmJ8BoMw6rFES/sn4zZA9qTMspiD0FN63wGOqHrY
         7xo+A1vrOy3JvLalKCI859B53wr1o4rD0DS7EUitD9IYh4jEoL0JhW7BeM+mXfL3PTFr
         I0xo+SSoXJH03tgW0rRlqevQ19+2mNXr1G/32hqpRy2ajl6p5lNuQuAYwEGdW2DMQ3Hy
         8LUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540954; x=1799145754;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOftgZBQZ6vUZ2mHyObCUPxBTfxr3UBo0S5tnw/ki5E=;
        b=MXQF8YpF4d18jtCuBogqj/m7KeVxqiWqkqMAO6cD8mYOPdflOZ6yHokwWp1WOsv6fm
         YRL08zUFZL8Tr+A2aCGkIFzV6uk6482x410d6PqP9FyV1X1vGDYdDBIX3trTPYijmJ5z
         d+UOC3uRCWyJkveX9RwxnuWPjp0LnGRgnIk621QbwLsIzkXRAySU4V+7eVvVbpTNkOqt
         nCWqgrvaWemKSHN12xGe8hV2n9Seskt2NyWwTYSDj3avhzxF2C/zsetLqWECzQfEUqVw
         hi81akQfcBLdmSupNbRPZszwpjoBEYgMjfYrlOIkdF2/OmdbN9NWV7akikfHGZ4aZ6F/
         1+lA==
X-Gm-Message-State: AB4q+uEwFzB7FN6q/V3/2ceXqL6BzFO8YtoYJvllLLDJTWbYHyEm6Dld
	0I5XzY/viFtxxgRokJnZA6+qth265OfMs99TCko54nzNtcyq+w6VMiBGEJ+R
X-Gm-Gg: AZFdTZcLs4L02xrSDfINVapxMpjXCOQWVuPgHt2hFlulBTk28p0ToEoqXv6GydvrnJQ
	Cx4Geyo5lGLOcpXBhyuL4GRwry5jptjc/kquwPrgKvi7pmXyPGUVoP82+T+wu/2Z4AZBga/Ayot
	JoO7K9EPRKs9VkRBV9YVrtrwwOI6da+RjusYaNi69XY4RwkALp/mmuyc8hp51DML3UL7SEyEWQW
	Dmxh8yks3HbDnwuoYooM293jI2peIHIt3PPCvOhpQi+f3g2MMXLrSC+r+WegfuWqvc5CZrEDgRc
	4ws6qCpFKvn18BQfNjGWNQ7qWrclPF1UCB67lP90UdFIXMgX/FWrtmpJlbui1K7Y9sRfeYSr0tB
	VMRfgQ4yxVTJlbyoz0LSe8QgYClNZBmOk3vjGc/KIdUDTWPA7XXAvxSYzlguCBrd0MPTRgxzJaD
	0ihrd+wfKGFCNDjGcczd8tQmDAa8lMWOdOn7F66BH7r2qGKvdr9vlAl+Oaw3trgIgWLVpyECbe2
	QveWBmNbkEXujMhyk2wYzaZix8blyTZi4xuSNmu56omwXI2vn1Vd0naZfNNW4zkEczVFuYD8ysq
	cDnoIaL7FYBx1m1/dU6IkqIHINOSWH4wvUG2PG3eRD31+8GKMymwipOpaWlEvFk=
X-Received: by 2002:a05:6830:71a1:b0:866:c784:27f0 with SMTP id 46e09a7af769-866c78488c5mr11830286a34.17.1798540953833;
        Tue, 29 Dec 2026 02:42:33 -0800 (PST)
Received: from github.com ([20.221.68.251])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm29873899a34.20.2026.12.29.02.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:42:33 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261229092951.778075-1-zhangminghui01@kylinos.cn>
References: <20261229092951.778075-1-zhangminghui01@kylinos.cn>
Subject: Re: [PATCH mptcp-next v2] mptcp: reset sendmsg info when switching
 subflows
Message-ID: <f473e823-423b-798c-a388-252d6a5090fe@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 10:42:32 +0000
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

Hi Minghui,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline regression:sched-bbr(4) =
regression:sched-loss regression:sched-mem-pressure =
regression:sched-rmem(3) regression:sched-rr(2) regression:sched-serverlim =
validation:sched-loss =E2=9A=A0=EF=B8=8F  (5 improvements, 67 new outliers =
to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/=
runs/52495120249

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/bdb39e206d81
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1255991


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
