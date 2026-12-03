Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273909;
	b=QsjJf7UczSMg/hnEMG5Vs8hxeBuWb8ARRtI8n45bt5rYS9V5dTVWXbrq7II/fa6UJtno
	 AT+XPVVkPEV9DKIhQ5nKCnD61lW9RoDlQ/pqaHAT04vQoCzNkS1uGtLbkFuk12iLfOrst
	 ZKjnrpUJ2wxFEN26WP37fo75Fh3YPRlKUmsSuKmE8JggwfqKy1iV0qMSufiFp7xIAAN8D
	 MHeB+Met0CfOZNRYxI6BiqVdtsffl+1siG8uS6zpY971ADfcr0vHJA13Qw94ddvkHoS4q
	 MIkn0dNMdxA3CkXWLPf8CMzJB6qQKX/BI3yABpWz8qWZ0tv+G++XuNXEIHOjbwDP62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=MHuigQBXWYYC0Wqju6zAe/Pcn3Dh6TF++1qIfow4Yv0=;
	b=HlyookF5gvDGYbO/esgvwUiSvM6bHjSoRnpiapySGBgSTqI4pLHw2PrIG+3+mI3F0TNk
	 rjkJFpwmw0VFoqqC3iVUK60V1zRtvAHhzkvBr7LiM7pvh9StFssfSmg50RE3hxrdY+Xha
	 6RV9UmF5tPA80ObJjZySItsSthNhRvpW24na+FrPtsSuEV90xL2SqUNhkoqOzbnKAYyyr
	 oGbboPU8awuPfq/5mZ8U7Ayqi79ckGia4b+9qkKN7zY2HDMeL7mJdis1TbtkjP8iYujlI
	 TVaWSSS20qEucfNmGE1AkYlq4llCMoYoNLjsN/Idzef5pklG7rNPfXJOmq4vyf2KIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfLZRtnP;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35016606A689
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 04:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35016606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfLZRtnP
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so5600894b3a.3
        for <mptcp@lists.linux.dev>; Wed, 02 Dec 2026 20:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796273908; x=1796878708; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MHuigQBXWYYC0Wqju6zAe/Pcn3Dh6TF++1qIfow4Yv0=;
        b=AfLZRtnPexVDvafMhCA2hr+QoSthEJF5cP34tcGfxOFU12Rt741Sf32zvoZbAg+kbn
         Fy9MCLzX8YHbljBNxmssJFv2VdWvVYuVSJYL5KW1bMo0Jts9SKwxhtmv0NhbU9d8B0Cm
         SuBCrBSMqkSFXPYsXBsM9Avb0Rf66gMO+x9VpkHtZNXGCusIvLgaZgCMEVMAbcb5S6x3
         SmbBdu6sqZGsAp6i+3yCxCV5IQ9vcdygPrG7QjcLlcyvFXSHdXDm/n1AhQBHZVJoDu9/
         JjdunqFhhsuUvziYfbKLfnz56gbsrE2g9JyWjqrIZTnp+RMZ7TtihIDjLKzf7A/ZBSAj
         v8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273908; x=1796878708;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHuigQBXWYYC0Wqju6zAe/Pcn3Dh6TF++1qIfow4Yv0=;
        b=K+4/zvMTWyyBFSfo4eDa0MHUP7mmeee80bQgWlgD4iLifWSb0+1h2BHdF/Vu/dYu9K
         iHayD1Y2bx8aChYGeX+yYVZMLLiN8Eg8eqz7hI4rfaI2PEmQpyZadk/ZJNRZyAQmxLsd
         zCSgevlIinkFgzGEyxlzQXFUB/AxkRb61tp0SIOovei3HiEH26YAJ32gTIhu5BXKiPGy
         l0hD0sLLM0iHstDT4s0noqOpF0+WVv7AX5CA0vFx8+IoEAHt4XPHUHNp+YvAHVQAqSw+
         f45jRiAVxuKN36lcbK8vlFpeBgEoJNnPTCkr39+Jewfet7i9O1GUflbqpCqemLneHXnK
         jdeA==
X-Gm-Message-State: APuU4Z/44OKgO+vpvkbQxfkeqj2EIQ435cjn6EXebEBcdUTIhbqbY64J
	9RAjBA5/ZDrnat19COozLhrIKZKaSZnBUi/eFnv9BSBUXqG6bfRdlTLXYvUw
X-Gm-Gg: AZFdTZf4GA/Qg2HaMAErpiRG0+bRbKNEESkPnazxDm4+087+z0PdTO82gzd0Grs+rSj
	AphYLx5X9z0KtehCLanRDTUa4AKSf3YwYYcmQbYfpINlF6pvnekEui2ULLPdBQn1HGeBm2s2+si
	+N72si8Ah1mxtswx4CVf77hPEuZgPELrgfyWRTAZszvoGMrFy8o4DPnJaBKzbqvtcofUb050l3D
	yYnNFH2TlgwC40erE5J92HqJZOHgG5vZHcC1WnejBtshrVZDqwB3LbEUm9OuNcK0l8t3JIIQrJr
	c52BXx/xUkARH1nCHg8prYO2HxPmHBUPQ1Fx+QkH7XC6pQ22JNPZPx5E3lYrQsR0Iq6DUNnutwt
	7VaSBObgxhjt2ErtHQx0/YYV6aHjfeGJ59HJUoznd3rWb4T6M49bTvfV89tPT/e5ZYOny0pIYoI
	dMPqdq0zBBOfxPG9TSB56ldGvNCvLBJv87B7MS0m/peSAdmGIaPGmjQoHA1+NGRG4oivA7CXtPo
	HWVzSOjBmSE4s9tVo0ZFolZAVJ6FYupJT8VRu+geki9U/YHqqScUIw9ueuzCgdgYn68XabRR0lO
	tQsT8McOmiVVzBBalggVL+jMS7BaIPMC2zQN2br3
X-Received: by 2002:a05:6a20:9e47:b0:40c:70dc:13ab with SMTP id adf61e73a8af0-40c70dc17e2mr19396936637.80.1796273908317;
        Wed, 02 Dec 2026 20:58:28 -0800 (PST)
Received: from github.com ([68.220.61.12])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d028a54sm21509305a12.18.2026.12.02.20.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:58:27 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Gang Yan <yangang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <cover.1796269554.git.tanggeliang@kylinos.cn>
References: <cover.1796269554.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v9 0/4] prepare interfaces for kTLS and
 sockmap support
Message-ID: <429fbaaf-be22-7aa7-c4b7-34f43be07a19@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 04:58:26 +0000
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

- KVM Validation: normal (except selftest_mptcp_join): Unstable: 1 failed =
test(s): packetdrill_sockopts =E2=9A=A0=EF=B8=8F=20
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure(2) regression:sched-bbr =
validation:sched-bbr validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (61 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/47033591043

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/98eee6d33d=
a7
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1230149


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
