Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507951;
	b=qMqeB/9RdFoc8ZY1A/eQHarL1ycnK/BE+op8pG5Qzmh+2gSAmfoh1j1CU3SQRbwoFClm
	 8mWfr1eHCqHvGvksd6Q32ywQR3aNN7/2kcFc7gJW/YCJcW9J4YH4qQviDWCs5Zgcxkp1j
	 G9RMA2SBQCZH5B8IBzEtPrq4YB9ouR8Kw+iWzlqzL+doE8DANN/Apfr2Zo4KJ+UWRcFp+
	 UXx1Yx3mQ52XKEMKHAgwUlQ0nO12VyIcH0oe+BwNXDmxvISdk2F0bXce1CdvQwmPiogrn
	 5mBcX1G1r0Isg+eT9lAHb7vSVwwBHJKidMLXWV+q6oRJhB18KsuL4prjNzDRj7ZpwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=M324QZTZq4eV37TWWlfZTeQifmvjNdWszLf1bDoN+OY=;
	b=rGSt5hiNBu1YsUna14xYd4YhhLI2/+ATlkSpT2HA13of1GENNXn4AvQ3WXoRyC6neUUK
	 4jPpu0mzuhnEtOaRKA7pcmcm3q53WaNHjZMjZOHmM9dImnoAqO+lyYJ8ZKHJdFbwLmMor
	 yYE8T5BMdm6uKhh7T4c9iTY7F3VX2olP9lR3qD0rQDZBijxZxcbNp3mhFPXHLOmQcqDgs
	 HwmhU886GQ6sECieuRyiSW4plAlLz6jbqV7uFX20jmnZX7FnJjUSW1GY/zPk3MLliXuyx
	 1+gh3esPvYjxPXqvlgjhcdUqZZCjfWCrSc5sYGFuLbch92rwGamkyZqKc9//+OnqfWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKFiYWqy;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837F3606A32C
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837F3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKFiYWqy
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d1aec63541so273764b3a.3
        for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 03:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507951; x=1798112751; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M324QZTZq4eV37TWWlfZTeQifmvjNdWszLf1bDoN+OY=;
        b=DKFiYWqysQejyX7PzTXFJ3rK27Sq+yucOfn69qirV30FqQW3zZ0wO3WW8coTigPjsi
         mH8aCbQDOnbGMEE+bMUdflWfDm4qc4MeYlEH4yOuwFxstBhJj1iubPYXIoVCHQqfduqE
         8HKne8LxZt08i+gZ4fhqQgupsKNpm9PLBbKUfOapuBCJoAKrnKqYIRlVPCpDEcjg5C28
         d2dCM5IyHj6uPOM3gK+zRLGptKMAR7fzdtuS1HFYZSeZuXYbqbSeR/ksPzHAzIGh0xsc
         Zv17PyYKohsTnCbyf8PW2Ce0ncU8OGLMs0CKc356AnDBF8eaPz4WXoAzn4y0tgUG3ZyW
         9eZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507951; x=1798112751;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M324QZTZq4eV37TWWlfZTeQifmvjNdWszLf1bDoN+OY=;
        b=kr4jsTWoENAn9pUBYm+K3dXa9c/1EUJU5WiN8pYm3Uc8zwYcipAHjxQj6kjiX6wW1J
         mq+/khlbyjdG+uHNhpa70B+qXHJpyYpDl1i88kqYY1opvxCdPfvk9wQNVFf4McfEPONJ
         lZrjqD/biNBW8YYMQHGh5oaOMKIgP/DK1D0XG02N7cpuzKdZS9o5AfElAXUnf+u3UvMm
         kD4hPzvSxb+BWjOcWi/vjEHriTbMFP8Hlb3m1lqC4Y56oKPFsK8FXnQ5jRtkNGq9FM+9
         411+SvoU7hNAIHOoofSO9yTd5jR17eqDYDCRVI8s2vd1j2Rb9mHvMtF1QiCdgbRIZWSw
         f73Q==
X-Gm-Message-State: AB4q+uHyvGDT5iTUmybi3/afDhflPeA70g/LwXKUKLoG4WF7v4jG7WhG
	Nt0q+jdNwsbDjJ1d/glzqDlfWasOkmqcUPGf05w7m2SoKKEUNCYSnC+cLXaG
X-Gm-Gg: AZFdTZdE7v4ECA4qyLEZJM+8weeB6w8zIHLf2b0jiFLwpu09ZybBGAJeEQvXMy9H6sb
	ljyEzgzxQwbnDZ6VCDWTQa6eJoivNycjzI55woQdEuOKxlEUEfrjgNA0vm8yyVfZMG30EbGmTDw
	joOSfSBERVf1wq4V8u5FGlRs+Jeyg9oAEmv8bvQT7j5wjrevLb19T0ek7z6g6Qqkt2kWpe/K5uo
	sy8nEayOlHEIdhxfgHzZllOK95P/f9zGqqxvbSVMX822tAyZllZKJegdpk51+NAmhwCBvMS0RN/
	cZkzfSYsB4+ZbY0YPRMzTPm0JdngqaJhQAvK9ZOrgrAho9PNmDFzubbUAPSGXHZxIj5utp3X89u
	4PuaBE22vATV8JXvO7yq9HXz+EfeNT+JDfzY7MDAougS/rw+5eSg6K/eNAq0eriZkIpwAlBZiUB
	NYq5URWyWN+EO6TKuJtJggTOnZSqDv9u0Kwn5dpTEs5dfPUbGJJ1kGGAC48m3PsnbGTiqGRgy7U
	lDEfUrFhVmSHkzAlWqNBQ4rqBI8AicnX+hW4glH0OpfaXozcKDs6MHeU+Eo4jwY/DQfvPVqV6hu
	J9HrT7/X+fB96htJy7XotLQnWA6yEuzAzc/UKQx69MC3rY5VUmiLZGKqHX3gtjPIgPuc5yI94qo
	L0FxRRPktw30pTRpfyKBnjtIddmcen89KI51RsoFJ50vcsR36CFm9t8mw/Iw5
X-Received: by 2002:a05:6a00:27a3:b0:8e1:cbec:c9cd with SMTP id d2e1a72fcca58-8f21062e219mr1242111b3a.42.1797507950678;
        Thu, 17 Dec 2026 03:45:50 -0800 (PST)
Received: from github.com (ec2-3-42-157-123.us-west-2.compute.amazonaws.com. [3.42.157.123])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm8550874b3a.13.2026.12.17.03.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:45:50 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c@kernel.org>
References: <20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c@kernel.org>
Subject: Re: [PATCH mptcp-next v5 0/3] mptcp: options: MIB for invalid &
 drop suboptions
Message-ID: <2f492589-62bd-ea6c-f84e-4a2dc938daf8@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 11:45:49 +0000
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
- Perf: Unstable: regression:sched-baseline regression:sched-cpu-preempt(2)=
 regression:sched-rr regression:sched-serverlim(4) validation:sched-loss(2)=
 =E2=9A=A0=EF=B8=8F  (7 improvements, 78 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/500363=
50405

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/0155f126cf5c
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1246537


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
