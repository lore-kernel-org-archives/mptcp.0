Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625901;
	b=Y+KJm0X8/c29r8gUvJYI5gbP3hacfYVkyw/MNZq3eSunxzEtpm6hzej17iFudg31mXG5
	 jjXdq0C2U8YxkPZ4y1rDvD3Euq/TcjTWeT3rigtHAFEWUNsew06EtG8524+XJ8UpDDyqf
	 n+PoCeOgHCqknLYUfNj21dVNEieRQZWzPmRW3MHoBzElQIa1SyomcKuWTBZWgj3aX+yKk
	 6lqc9PTUieIRAQZITkjZkC53O9guCAtyZwu7iVT28CiPFUcm1yPEjV9iQZu9pgCg58nNV
	 /H0iqKI5zC9khjzYfFJ1cNMbzsmx+QeUXad5zaYe0j3YA49dehr5S6LDtnYNHhimFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=hMWdYWfOpqCa3SAWVUlasiRiyOARCPmglOday1L4moc=;
	b=JquUAAPNBFUoqATSE0SfyANlGHyME7cNmR+Q4DkeawyyOdimFuvBopmuzd7U/KVyecin
	 AnPnCqWgA/+kFucOjfL0lRGWhnFjpxXxOdMNhHCNSJOR0RI+LhTDZKxD9Fa8LhwO6+fM1
	 XOHGmolsOBJVpQxamkTXe2Wd2jFD5Qr2cCVRmrz1fNJyRaJN4aNMSg8L4BJUerrktV19T
	 e1HAYmiQMfL3GYVA7OA7eu6E7sCIi6Bc+iH7KgZ8O93n0N6BypbZL+gPP8pCW22oswvg3
	 OnacjdWlbT+acxsHMrM0rmwhpQuabrenFGXBtVQTUF07WHgJps4Dzk0fugbGCRGJfOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERLxh3E9;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84508606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 10:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84508606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERLxh3E9
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso13470172eec.0
        for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 02:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625900; x=1799230700; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hMWdYWfOpqCa3SAWVUlasiRiyOARCPmglOday1L4moc=;
        b=ERLxh3E9+9Z0+xUlVdq0k9aqCzZ1+A3GE2pc/tE4lbsittjKA/x4gGi5bKVWxyMhil
         5hTFESEXIl+xzL4nRPD3qwJ8rv/nnNuh1x+fO7jnsJlpvquRhWTtc4UALbI2EnBumDIo
         6DQUOX3TbKR6+a/fRJJQ+HvC/gLiucy1xi/7xwqGMMj9iFVFO9gkMGD9A2XSPZRv/i1e
         kI8H+qM2VaTxLDX2CPe8pVoSOv4yqMVDHTVtplPg60ML3wfoh4mstP2qYk6jsqjpvqyS
         X/mPpDA5rB/LAxJLg7PYt4zg3UudWVWqgIsZWSSnP6eypaiZaqIFJMsITi3wseKb35ab
         nZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625900; x=1799230700;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMWdYWfOpqCa3SAWVUlasiRiyOARCPmglOday1L4moc=;
        b=146mcd/V40IBSxTpPvbfrlDC4w45nh0crSUqTH3WIN55T5YkaSu8tgBhh1nc0HPDFE
         7DoS/ZC1DlkooPKdE8xIMxGZHDaV04hbu13oJVaXMWfR8H91/2KyrEegz6yhkCIHnOAF
         klOEShixWTVTvy3wZj9MNOSSZBunvZxiWcZj3fD9AYDuWBycNZsNPNouwLRP2NSpt7aP
         fhk8cs1iML/VNi3NyrHGA1r9+C8VAexhJ4di/kT4rXLL/J2iF6qQYyF07gZBRh6t5teh
         rCxsD8+9YJB6P85vxKswnpHBIedpKIsaL1Bb1JULNgcDBzPZX9Bolu/r1vk6ehfsKuTD
         b0+A==
X-Gm-Message-State: AB4q+uGqnbqBb4F6Q8+TSc7kwWOnTvqMiHhRmLGoJQ+Mj2unM5IbzdBN
	++53pUiov0ENuBa+lUA7/4RYRCaai3CjsIyKznQVfbe6mq/CYL+AMN8=
X-Gm-Gg: AZFdTZeRZaiWppcYP+cGLvMLw24gntTA8eLB+6KqwjFguuPyAw/uMAhoEuPvPgjK9+u
	1r2XuEtV/5N7Jsfs744rpO96NUbLtp2VTJCDc4MJU2+ymVL5nc84MWvAV7b1wEmPfGffe0MBHP7
	jzmIJVz6XdL2QG8FZ0sOJ/Hkkz5QuPZbfCHjzVHmYXihnmDTZmRY/NRMw36UB/Ky4QLxJIqV/vT
	6mbdKTOxpOfwTQIYg5fCL4AKPPP5VRsUXS6UmmnwtsyaPlbRDFRtgQ0rf5RNEpLbhjowGLynFjv
	q65+gvsd0qLg3NkB7JVr5WmNLIHyuHkX8pgN05tV/RECpJSxR2/LCoZFPIn6SxSaLcgRS6jfqsS
	sYYceht2/e1ttM3uJopZ1CvWPgBtQVZ0Wgb4qwhqZXyVkV0k/xPyXTEiYp3gqbDDgX002ge8Zzr
	eEtjpN0Eei0lW2UIt/rJp22lrXQWZS8hCpTqT8CyqhnlIHhSgWOxTsduOYAi9RCT/TxmG7FGNok
	2RB9x7nJTWv8TUkU2sHdVA5MaZdyU7f4NleI6Jv63dZo3p+QsJXCsHGbkNTKsJmu4ONY1VHBnEc
	oNN2EbqyilvAjfOpERDijCzhlprAhVGWn7BbNmiH7Y4hTsmSzYTUGs9q8OC9qHM=
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38b2787add3mr35630897eec.26.1798625900392;
        Wed, 30 Dec 2026 02:18:20 -0800 (PST)
Received: from github.com ([172.132.54.93])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm46233282eec.6.2026.12.30.02.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:18:20 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
Subject: Re: [PATCH mptcp-net v2 0/8] mptcp: do not drop small skbs already
 acked by TCP
Message-ID: <d9b7b74d-5143-3d2b-cf56-373cc533f060@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 10:18:19 +0000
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
- Perf: Unstable: regression:sched-bbr(4) regression:sched-bidir(2) =
regression:sched-clientlim regression:sched-loss(4) =
regression:sched-mem-pressure(3) regression:sched-rmem(3) =
regression:sched-rr(3) regression:sched-serverlim validation:sched-loss(2) =
=E2=9A=A0=EF=B8=8F  (4 improvements, 83 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/527218=
26533

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/ea2da0166d7f
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1256868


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
